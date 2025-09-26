import 'package:flutter/material.dart';

class HeadStatus extends StatefulWidget {
  const HeadStatus({super.key});

  @override
  State<HeadStatus> createState() => _HeadStatusState();
}

class _HeadStatusState extends State<HeadStatus> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      child: Stack(
        children: [
          Row(children: [
            CircleAvatar(
              backgroundImage: NetworkImage('https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1'),
            ),
            Text('My status', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          ],),
          Positioned(
            bottom: 0,
            // right: 2,
            child: IconButton(onPressed: (){},
                icon: Icon(Icons.add_circle,color: Colors.green[400],size: 20,)
            ),
          )
        ],
      ),
    );
  }
}
