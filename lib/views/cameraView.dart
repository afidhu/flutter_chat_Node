import 'dart:io';

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CameraViewScreen extends StatelessWidget {
  final String imagePath;
  const CameraViewScreen({super.key, required this.imagePath,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,

        actions: [
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.crop_rotate , size: 27,)
          ),
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.emoji_emotions , size: 27,)
          ),
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.title , size: 27,)
          ),
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.edit , size: 27,)
          ),
        ],
      ),
      body: Container(
        child: Stack(
          children: [
            Image.file(
                (File(imagePath)),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: TextFormField(
                maxLines: 5,
                minLines: 1,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: EdgeInsets.all(10),
                  hintText: 'Add Captions',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  prefix: Icon(Icons.add_photo_alternate)
                )
              ),
            )
          ],
        )
      ),
    );
  }
}
