import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        child: Column(
          children: [
            Center(child: Text('Welcome to Whatssap ',textAlign: TextAlign.center, style: TextStyle(color: Colors.green, fontSize: 30, fontWeight: FontWeight.bold ) ))
          ,
            SizedBox(height: 50,)
            ,SizedBox(
            child: Image.asset('assets/bg.png', color: Colors.greenAccent,height: Get.height*0.4,)
          ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: RichText(
                  text: TextSpan(
                    // text: 'Click on ',
                    style: TextStyle(color: Colors.black, fontSize: 15),

                    children: [
                      TextSpan(
                        text: 'Agree And Continue to Accept the',
                        style: TextStyle(color: Colors.black)
                      ),
                      TextSpan(
                          text: ' Terms of Services as a Policy privacy',
                          style: TextStyle(color: Colors.cyan)
                      ),
                    ]
                  ),
              ),
            ),
            SizedBox(height: 10,),

            MaterialButton(
              color: Colors.green,
                onPressed: (){},
              child: Text('Agree And Continue'),
            )
          ],
        ),
      ),
    );
  }
}

