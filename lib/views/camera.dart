import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_node_chat/views/videoview.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../main.dart';
import 'cameraView.dart'; // to access the global cameras variable


class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _cameraController;
  Future<void>? cameraValue;
  bool isRecording = false;
  XFile? videoFile;
  bool flash = false;
  bool isCameraFront =true;

  @override
  void initState() {
    super.initState();
    if (cameras.isNotEmpty) {
      _cameraController = CameraController(
        cameras[0],
        ResolutionPreset.high,
      );
      cameraValue = _cameraController!.initialize();
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          cameraValue == null
              ? const Center(child: Text("No Camera Found"))
              : FutureBuilder(
            future: cameraValue,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return CameraPreview(_cameraController!, );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
          Positioned(
            bottom: 20,
            right: 0,
            left: 10,
            child: Container(
              margin: EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      IconButton(
                          onPressed: (){
                            setState(() {
                              flash =!flash;
                            });
                            if(flash){
                              _cameraController!.setFlashMode(FlashMode.torch);
                            }else{
                              _cameraController!.setFlashMode(FlashMode.off);
                            }
                          },
                             icon :flash?Icon(Icons.flash_on, color: Colors.white,) : Icon(Icons.flash_off, color: Colors.white,)
                      ),
                      GestureDetector(
                          onTap: (){
                            if(!isRecording){
                              takePhoto();
                            }
                          },
                          onLongPress: () async {
                            if (!_cameraController!.value.isInitialized) return;

                            setState(() => isRecording = true);

                            try {
                              await _cameraController!.startVideoRecording();
                              print("Recording started");
                            } catch (e) {
                              print("Error starting recording: $e");
                            }
                          },
                          onLongPressUp: () async {
                            try {
                              videoFile = await _cameraController!.stopVideoRecording();

                              // Optional: copy to temp path with custom name
                              final path = join(
                                (await getTemporaryDirectory()).path,
                                '${DateTime.now().millisecondsSinceEpoch}.mp4',
                              );
                              await File(videoFile!.path).copy(path);

                              print("Video saved at: $path");

                              Get.to(() => VideoPreviewScreen(videoPath: path));
                            } catch (e) {
                              print("Error stopping video recording: $e");
                            }

                            setState(() => isRecording = false);
                          },
                          child :isRecording?Icon(Icons.radio_button_on, color: Colors.red,) : Icon(Icons.panorama_fish_eye, color: Colors.white,)
                      ),
                      IconButton(
                          onPressed: (){
                            setState(() {
                              isCameraFront =! isCameraFront;
                            });
                            int cameraPos =isCameraFront?0:1;
                            _cameraController = CameraController(
                              cameras[cameraPos],ResolutionPreset.high,
                            );
                            cameraValue = _cameraController!.initialize();
                          },
                          icon : Icon(Icons.flip_camera_ios, color: Colors.white,)
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  void takePhoto() async {
    try {
      if (!_cameraController!.value.isInitialized) return;

      // Take the picture → returns XFile
      final XFile file = await _cameraController!.takePicture();

      // Optional: copy to custom path
      final path = join(
        (await getTemporaryDirectory()).path,
        '${DateTime.now()}.png',
      );
      await File(file.path).copy(path);

      // Navigate and pass the saved path
      Get.to(() => CameraViewScreen(imagePath: path));
    } catch (e) {
      print("Error while taking photo: $e");
    }
  }

}
