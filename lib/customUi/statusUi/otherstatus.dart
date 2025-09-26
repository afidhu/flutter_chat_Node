import 'package:flutter/material.dart';
class OtherStatus extends StatefulWidget {
  const OtherStatus({super.key});

  @override
  State<OtherStatus> createState() => _OtherStatusState();
}

class _OtherStatusState extends State<OtherStatus> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
        itemBuilder: (context, index){
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage('https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1'),
            ),
            title: Text('juma'),
            subtitle: Text('Today at 01:39'),
          );
        }
    );
  }
}
