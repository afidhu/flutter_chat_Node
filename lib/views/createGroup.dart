import 'package:flutter/material.dart';

import '../customUi/avarterCard.dart';
import '../customUi/buttonCard.dart';
import '../customUi/contactCard.dart';
import '../model/chatModal.dart';

class CreateGroups extends StatefulWidget {
  const CreateGroups({super.key});

  @override
  State<CreateGroups> createState() => _CreateGroups();
}

class _CreateGroups extends State<CreateGroups> {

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
            Text('New Group'),
            Text('add Group')
          ],
        ),

      ),
      body: Container(
        child: Column(
          children: [
            SizedBox(
              height: 40,
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                // physics:NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount:  10,
                  itemBuilder: (context, index){
                    return AvarterCard();
                  }
              ),
            ),
            Expanded(
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                itemCount: chatContact.length,
                itemBuilder: (context, index){
                  var chatContactList=chatContact[index];
                  return ContactCard(chatContacts:chatContactList);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
