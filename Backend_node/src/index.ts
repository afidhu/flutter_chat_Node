import express from "express";
import http from "http";
import { Server as SocketIOServer, Socket } from "socket.io";

const app = express();
const PORT = 5000;

// Create HTTP server and attach Socket.IO
const server = http.createServer(app);
const io = new SocketIOServer(server, {
  cors: {
    origin: "*", // adjust for production
  },
});

app.use(express.json());

var clients: Record<string, any> = {};

io.on('connection', (socket) => { 
  console.log(socket.id, 'ok');
  socket.on('/test', (id)=>{
    console.log(id);
    clients[id]=socket
    console.log(clients)
  })
  socket.on('message',(smg)=>{
    console.log(smg)

    let targetId =String(smg.target_id)
    if(  clients[targetId]){
    clients[targetId].emit('message', smg);
    }
  })
});


server.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});
