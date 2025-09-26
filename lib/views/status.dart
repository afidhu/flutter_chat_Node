import 'package:flutter/material.dart';

import '../customUi/statusUi/headStatus.dart';
import '../customUi/statusUi/otherstatus.dart';

class StatusPage extends StatefulWidget {
  const StatusPage({super.key});

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Column(
        children: [
          SizedBox(
            height: 40,
              child: HeadStatus()
          ),
         SizedBox(
           child: Align(
             alignment: Alignment.centerLeft,
             child: Container(
               margin: EdgeInsets.only(left: 10, top: 10, bottom: 10),
               color: Colors.grey[400],
               width: double.infinity,
               child: Text('Recent Status'),
             ),
           ),
         ),

          Expanded(
              child: OtherStatus()
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){},
         child: Icon(Icons.edit),
      )
      ,
    );
  }
}
