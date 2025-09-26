import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ReplyCard extends StatelessWidget {
  const ReplyCard({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Get.width*0.5,
        ),
        child: Card(
          color: Colors.white70,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 8,
                  right: 10,
                  top: 5,
                  bottom: 20,
                ),
                child: Text(message,style: TextStyle(color: Colors.black),),
              ),

              Positioned(
                bottom: 4,
                right: 10,
                child:  Text('20:33'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
