import 'package:image_picker/image_picker.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:socket_io_client/socket_io_client.dart';
import '../controllers/loginController.dart';
import '../customUi/onMessageCard.dart';
import '../customUi/reply_Card.dart';
import '../model/chatModal.dart';
import '../model/messageModel.dart';
import 'cameraView.dart';

class IndividualPage extends StatefulWidget {
  // final ChatModel chatsDataSingle ;
  const IndividualPage({super.key,});

  @override
  State<IndividualPage> createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  TextEditingController controllerSmg = TextEditingController();
  AuthController controllerauth =Get.put(AuthController());
  ScrollController scrollController = ScrollController();

  ChatModel  chatsDataSingle =Get.arguments;

  bool isEmojiPicker = false;
  bool sendButton =false;
  FocusNode focusNodes =FocusNode();

  IO.Socket? socket;

  List<MessageModel> messages =[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    focusNodes.addListener((){
      if(focusNodes.hasFocus){
        setState(() {
          isEmojiPicker = false;
        });
      }
    });

    myConnect();
  }

void myConnect(){
    socket =IO.io("http://192.168.1.133:5000", <String, dynamic>{
      "transports": ["websocket"],
      "autoConnect": false,
    });
    socket?.connect();
    socket?.onConnect((data){
      socket?.emit("/test", controllerauth.loginedUser.value.id);
      socket?.on('message', (smg){
        print('sms: $smg');
        setMessage('destination', smg['message']);
      });
      print('connected $data');
      socket?.emit("/test", chatsDataSingle.id);
    });
    print('connectedWell ${socket?.connected}');
}

void sendMessage(String message, int sourceId,int targetId ){
  setMessage('source', message);
    socket?.emit("message", {"message":message, "source_id":sourceId,'target_id':targetId,});
}

void setMessage(String types, String messageSend){
setState(() {
  messages.add(MessageModel(type: types.toString(), message: messageSend.toString(), time: DateTime.now().toString().trim().substring(11,16)));

});
}



  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset('assets/whatsapp_log.jpg',
          height: double.infinity,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.green[400],
            leadingWidth: Get.height*0.12,
            leading: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: (){
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back)
                ),
                CircleAvatar(
                  child: SvgPicture.asset(chatsDataSingle.isGroup? 'assets/group.svg':'assets/person.svg',color: Colors.white),
                )
              ],
            ),
            title: Column(
              children: [
                InkWell(
                  onTap: (){},
                    child: Text(chatsDataSingle.name.toString(),style: TextStyle(color: Colors.white,fontSize: 26),)),
                Text('Last seen, ${chatsDataSingle.time}',style: TextStyle(color: Colors.white,fontSize: 10)),
              ],
            ),
            actions: [
              IconButton(onPressed: (){}, icon: Icon(Icons.videocam)),
              IconButton(onPressed: (){}, icon: Icon(Icons.call)),
              PopupMenuButton(
                  itemBuilder: (_){
                    return[
                      PopupMenuItem(
                          value: 'new_group',
                          child: Text('New Group')
                      ),
                      PopupMenuItem(
                          value: 'broadcast',
                          child: Text('New broadcast')
                      ),
                      PopupMenuItem(
                          value: 'web',
                          child: Text('whatssap web')
                      ),
                      PopupMenuItem(
                          value: 'messages',
                          child: Text('starred messages')
                      ),
                      PopupMenuItem(
                          value: 'settings',
                          child: Text('settings')
                      ),
                    ];
                  }
              )
            ],
          ),
          body: Container(
            // margin: EdgeInsets.all(10),
            height: Get.height*0.9,
            child: WillPopScope(
              child: Stack(
                children: [
                  Container(
                    height: Get.height*0.78,
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: messages.length,
                        itemBuilder: (context, index){
                          if(messages[index].type == 'source'){
                            return OnMessageCard(message: messages[index].message,time: messages[index].time.toString());
                          }else{
                            return ReplyCard(message: messages[index].message, );

                          }
                        }
                    )
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.only(left: 10),
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                      child: TextFormField(
                                        controller: controllerSmg,
                                        focusNode: focusNodes,
                                        textAlign: TextAlign.start,
                                        keyboardType:TextInputType.multiline,
                                        maxLines: 5,
                                        minLines: 1,
                                        // maxLength: 100,
                                        textAlignVertical: TextAlignVertical(y: -1),
                                        decoration: InputDecoration(
                                            prefix: IconButton(
                                              onPressed:() {
                                                focusNodes.unfocus();
                                                focusNodes.canRequestFocus =false;
                                                  setState(() {
                                                    isEmojiPicker = !isEmojiPicker;
                                                  });
                                              },
                                              icon: Icon( Icons.emoji_emotions),
                                            ),
                                          suffix: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                  onPressed: (){
                                                    Get.bottomSheet(
                                                        myButtomSheet()
                                                    );
                                                  },
                                                  icon: Icon(Icons.attach_file)
                                              ),
                                              IconButton(
                                                  onPressed: (){},
                                                  icon: Icon(Icons.camera_alt)
                                              ),
                                            ],
                                          ),
                                          hintText: 'Tye message',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(25)
                                          )
                                        ),
                                        onChanged: (val){
                                          if(val.length >0){
                                            setState(() {
                                              sendButton=true;
                                            });

                                          }else{
                                            setState(() {
                                              sendButton =false;
                                            });
                                          }
                                        },

                                      )),
                              ),
                            ),
                            CircleAvatar(
                              backgroundColor: Colors.green[600],
                              child:IconButton(
                                  onPressed: (){
                                    if(sendButton){
                                      scrollController.animateTo(scrollController.position.maxScrollExtent, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
                                      sendMessage(controllerSmg.text,controllerauth.loginedUser.value.id!.toInt(),chatsDataSingle.id!.toInt(),);
                                      controllerSmg.clear();
                                      setState(() {
                                        sendButton=false;
                                      });
                                    }else{
                                      setState(() {
                                        isEmojiPicker = !isEmojiPicker;
                                      });
                                    }
                                  },
                                  icon: sendButton?Icon(Icons.send) : Icon(Icons.mic),
                              )
                            ),
                          ],
                        ),
                        isEmojiPicker ?emojSelect():Container(),
                      ],
                    ),
                  ),


              ],
              ),
              onWillPop: (){
                if(isEmojiPicker){
                  setState(() {
                    isEmojiPicker=false;
                  });
                }else{
                  Get.back();
                }
                return Future.value(false);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget emojSelect(){
    return DefaultTextStyle(
      style: TextStyle(fontFamily: 'NotoColorEmoji'),
      child: EmojiPicker(
        config: Config(
          height: 250,
          emojiViewConfig: EmojiViewConfig(
            emojiSizeMax: 28,
          ),
        ),
        onEmojiSelected: (category, emoji) {
          setState(() {
            controllerSmg.text = controllerSmg.text + emoji.emoji;
          });
          print(emoji);
        },
      ),
    );
  }

 Widget myButtomSheet(){
    return Container(
      height:MediaQuery.of(context).size.width,
      color: Colors.white,
      margin: EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width,
      child: Card(
        child: Column(
          children: [
            Row(
              children: [
                iconCreation(Icons.insert_drive_file, Colors.indigo,'Document', (){}),
                SizedBox(width: 10,),
                iconCreation(Icons.camera_alt, Colors.pink,'camera', (){}),
                iconCreation(Icons.insert_photo, Colors.purple,'Gallery',
                   myImagePicker()
                )
              ],
            ),
            Row(
              children: [
                iconCreation(Icons.headset, Colors.orange,'Audio', (){}),
                SizedBox(width: 10,),
                iconCreation(Icons.location_pin, Colors.pink,'Location', (){}),
                iconCreation(Icons.person, Colors.blue,'contact', (){}),
              ],
            )
          ],
        ),
      ),
    );
 }

  final ImagePicker picker = ImagePicker();

  myImagePicker() async{
// Pick an image.
   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
// Capture a photo.
  if(image?.path != null){
    Get.to(()=>CameraViewScreen(imagePath: image!.path));
  }
//    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
 }


 Widget iconCreation(IconData icons, Color color, String text, Function onTap){
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            child: IconButton(
                onPressed: (){},
                icon: Icon(icons,color: color)
            ),
          ),
          Text(text)
        ],
      ),
    );
 }
}

