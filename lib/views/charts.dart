import 'package:flutter/material.dart';
import 'package:flutter_node_chat/views/selectcontact.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../customUi/custom_card.dart';
import '../model/chatModal.dart';

class ChartsScreen extends StatefulWidget {
  const ChartsScreen({super.key,});


  @override
  State<ChartsScreen> createState() => _ChartsScreenState();
}

class _ChartsScreenState extends State<ChartsScreen> {

  List<ChatModel> chats =[
    ChatModel(name:'juma',currentMessage: 'HEllow',icon: 'person.svg',isGroup: false,time: '8:30 PM',id: 1),
    ChatModel(name:'asha',currentMessage: 'ok fine',icon: 'person.svg',isGroup: false,time: '8:30 PM',id: 2),
    ChatModel(name:'alex',currentMessage: 'dad',icon: 'group.svg',isGroup: true,time: '8:30 PM', id: 3),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index){
          var chatsList = chats[index];
          return CustomCard(chatsData: chatsList);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Get.to(()=>SelectContact());
        }
        ,
        child: Icon(Icons.chat),
      ),

    );
  }
}
