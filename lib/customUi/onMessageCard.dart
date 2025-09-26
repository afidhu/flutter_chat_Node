import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class OnMessageCard extends StatelessWidget {
  const OnMessageCard({super.key, required this.message, required this.time,});

  final String message;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Get.width*0.7,
          ),
        child: Card(
          color: Colors.green[200],
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 60,
                  top: 5,
                  bottom: 20,
                ),
                child: Text(message,style: TextStyle(color: Colors.white),),
              ),

              Positioned(
                bottom: 4,
                right: 10,
                child: Row(
                  children: [
                    Text(time,style: TextStyle(fontSize: 13,color: Colors.grey[600]),),
                    Icon(Icons.done_all)
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
