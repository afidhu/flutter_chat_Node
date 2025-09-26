import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../views/createGroup.dart';

class ButtonCard extends StatelessWidget {

  final name;
  final IconData icon;
  const ButtonCard({super.key, this.name,required this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(()=>CreateGroups());
      },
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green,

          child: Icon(icon)
        ),
        title: Text(name![0].toString().toUpperCase() + name!.substring(1).toString()),
      ),
    );;
  }
}
