import 'dart:ui';

import 'package:camera/camera.dart';
import 'package:firebase_todo/auth/loginscreen.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class CameraScreen extends StatefulWidget {
  final CameraDescription camera;
  CameraScreen({super.key, required this.camera});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
late CameraController _controller;
late Future<void> initializeCamera;
XFile? imageFile;
String message = '';


@override
  void initState() {
    super.initState();
    _controller = CameraController(
      widget.camera,
      ResolutionPreset.medium,
    );
    initializeCamera = _controller.initialize();
  }
@override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  Future<void> takePicture() async {
    try {
      await initializeCamera;
      final image = await _controller.takePicture();

      final face = await detectFace(File(image.path));

      if (face.isNotEmpty) {
        setState(() {
          message = 'Tidak ada wajah terdeteksi ${face.length}';

        });
      }else {
        setState(() {
          message = 'Wajah terdeteksi ${face.length}';
        });
      }

      setState(() {
        imageFile = image;
      });
    } catch (e) {
      setState(() {
        message = 'gagal mengambil gambar: $e karena error';
      });
    }
  }

  Future<List<Face>> detectFace(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final option = FaceDetectorOptions(
      performanceMode : FaceDetectorMode.accurate,
      enableLandmarks: true,
      enableContours: true,
      enableClassification: true,
    ); 
    final faceDetector = FaceDetector(options: option);

    final faces = faceDetector.processImage(inputImage);
    await faceDetector.close();
    return faces;
  }
  

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Camera Screen'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(message),
            FutureBuilder(
              future: initializeCamera, 
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return imageFile == null ? Image.file(File(imageFile!.path)) : CameraPreview(_controller);
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
            ElevatedButton(
              onPressed: (){
                takePicture();
              },
              onLongPress: () {
                setState(() {
                  imageFile = null;
                });
              } ,
              child: Icon(Icons.camera),
            ),
          ],
        ),
      ),
      floatingActionButton: imageFile != null ? FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
      },child: Icon(Icons.login),): Text('Absen Wajah Dulu')
    );
  }
}
