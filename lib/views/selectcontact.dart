import 'package:flutter/material.dart';

import '../customUi/buttonCard.dart';
import '../customUi/contactCard.dart';
import '../model/chatModal.dart';

class SelectContact extends StatefulWidget {
  const SelectContact({super.key});

  @override
  State<SelectContact> createState() => _SelectContactState();
}

class _SelectContactState extends State<SelectContact> {

 List<ChatModel> chatContact =[
   ChatModel(name:'dev hero',status: "all full stack", isGroup: false),
   ChatModel(name:'dev hero2',status: "all full stack2", isGroup: false),
   ChatModel(name:'dev hero3',status: "all full stack3", isGroup: false),

 ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        centerTitle: true,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select contact'),
            Text('256 contacts')
          ],
        ),
        actions: [
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.search)
          ),
          PopupMenuButton(
              itemBuilder: (_){
                return [
                  PopupMenuItem(
                      value: 'invite friend',
                      child: Text('invite friend')
                  ),
                  PopupMenuItem(
                      value: 'contacts',
                      child: Text('contacts')
                  ),
                  PopupMenuItem(
                      value: 'refresh',
                      child: Text('refresh')
                  ),
                  PopupMenuItem(
                      value: 'help',
                      child: Text('help ')
                  ),

                ];
              }
          )
        ],
      ),
      body: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: chatContact.length+2,
       itemBuilder: (context, index){

          if(index ==0){
            return ButtonCard(icon: Icons.group, name: "new group",);

          }else if(index ==1){
            return ButtonCard(icon: Icons.person_add, name: "new contact",);
          }
          var chatContactList=chatContact[index-2];
         return ContactCard(chatContacts:chatContactList);
       },
      ),
    );
  }
}
