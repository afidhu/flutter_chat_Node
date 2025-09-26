import 'package:flutter/material.dart';

import '../model/chatModal.dart';


class AvarterCard extends StatelessWidget {
  // final ChatModel chatContacts;
  const AvarterCard({super.key,});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.grey,
      child: Icon(Icons.person),
    );
  }
}
