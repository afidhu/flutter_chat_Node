import 'package:flutter/material.dart';
import 'package:flutter_node_chat/model/chatModal.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../views/createGroup.dart';

class ContactCard extends StatefulWidget {
  final ChatModel chatContacts;
  const ContactCard({super.key, required this.chatContacts});

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  List<ChatModel> selectedList =[];
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if(widget.chatContacts.isSelect ==false){
          setState(() {
            widget.chatContacts.isSelect == true;
            selectedList.add(widget.chatContacts);
          });
        }
        else{
          setState(() {
            widget.chatContacts.isSelect == false;
            selectedList.add(widget.chatContacts);
          });
        }
      },
      child: ListTile(
        leading: Stack(
          children: [
            CircleAvatar(
              child: SvgPicture.asset("assets/person.svg"),
            ),
            widget.chatContacts.isSelect? Positioned(
              // bottom: 5,
                right: -1,
                child:   CircleAvatar(
                  child: Icon(Icons.check_box, color: Colors.white,),
                )
            ) :Text('data'),
          ],
        ),
        title: Text(widget.chatContacts.name![0].toString().toUpperCase() + widget.chatContacts.name!.substring(1).toString()),
        subtitle: Text(widget.chatContacts.status.toString()),
      ),
    );
  }
}
