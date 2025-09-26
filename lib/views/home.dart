import 'package:flutter/material.dart';
import 'package:flutter_node_chat/views/status.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../model/chatModal.dart';
import 'camera.dart';
import 'charts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>  with SingleTickerProviderStateMixin{

  TabController? tabController;



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(length: 4, vsync: this, initialIndex: 0);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: Text('Whatsap Clone'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          // IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)),
          PopupMenuButton(
            onSelected: (val){
              print(val);
            },
              itemBuilder: (_){
                return [
                  PopupMenuItem(
                    value: 'new_group',
                      child: Text('New Group')
                  ),
                  PopupMenuItem(
                      value: 'broadcast',
                      child: Text('New broadcast')
                  ),
                  PopupMenuItem(
                      value: 'web',
                      child: Text('whatssap web')
                  ),
                  PopupMenuItem(
                      value: 'messages',
                      child: Text('starred messages')
                  ),
                  PopupMenuItem(
                      value: 'settings',
                      child: Text('settings')
                  ),
                ];
              }
          )
        ],
        bottom: TabBar(
          indicatorColor: Colors.white70,
        controller: tabController,
        tabs: [
          Tab(
            icon: Icon(Icons.camera_alt),
          ),
          Tab(
            text: 'Chats',
          ),
          Tab(
            text: 'STATUS',
          ),
          Tab(
            text: 'Calls',
          )
        ]),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          CameraScreen(),
          // Text('camera'),
          // Text('chat'),
          ChartsScreen(),
          // Text('status'),
          StatusPage(),
          Text('calls')
        ]
      ),
    );
  }
}
