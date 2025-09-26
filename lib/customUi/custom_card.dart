import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../model/chatModal.dart';
import '../views/individualPage.dart';

class CustomCard extends StatelessWidget {

  final ChatModel chatsData ;
  const CustomCard({super.key, required this.chatsData,});


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Get.to(()=>IndividualPage(), arguments: chatsData);
      },
      child: Column(
        children: [
          SizedBox(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey,
                child: SvgPicture.asset( chatsData.isGroup? 'assets/group.svg':'assets/person.svg',color: Colors.white),
                // child: Icon(Icons.group_rounded),
              ),
              title: Text(chatsData.name.toString()),
              trailing: Text(chatsData.time.toString()),
              subtitle: Row(
                children: [
                  Icon(Icons.done_all, color: Colors.green, size: 15,),
                  Text(chatsData.currentMessage.toString())
                ],
              )
            ),
          ),
          Divider(height: 1,)
        ],
      ),
    );
  }
}
