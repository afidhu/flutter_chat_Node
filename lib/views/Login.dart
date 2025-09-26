import 'package:flutter/material.dart';
import 'package:flutter_node_chat/customUi/buttonCard.dart';
import 'package:flutter_node_chat/views/home.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controllers/loginController.dart';
import '../model/chatModal.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  List<ChatModel> chats =[
    ChatModel(name:'juma',currentMessage: 'HEllow',icon: 'person.svg',isGroup: false,time: '8:30 PM',id: 1),
    ChatModel(name:'asha',currentMessage: 'ok fine',icon: 'person.svg',isGroup: false,time: '8:30 PM',id: 2),
    ChatModel(name:'alex',currentMessage: 'dad',icon: 'group.svg',isGroup: false,time: '8:30 PM',id: 3),
  ];

  AuthController controllerauth =Get.put(AuthController());
  late ChatModel sourceChat;

  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: chats.length,
          itemBuilder: (context, index){
            var data = chats[index];
            return InkWell(
                onTap: (){
                  // sourceChat=chats.removeAt(index);
                  print(data.id);
                  controllerauth.loginedUser.value=data;
                  Get.to(()=>HomeScreen());
                },
                child:ListTile(
                  leading: CircleAvatar(
                      backgroundColor: Colors.green,

                      child: Icon(Icons.person)
                  ),
                  title: Text(data.name![0].toString().toUpperCase() + data.name!.substring(1).toString()),
                ),
            );
          }
      ),
    );
  }
}
