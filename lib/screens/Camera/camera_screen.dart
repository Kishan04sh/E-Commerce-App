import 'package:camera/camera.dart';
import 'package:ecommerce/screens/Camera/captured_screen.dart';
import 'package:flutter/material.dart';

class CameraScreen extends StatefulWidget {
  final CameraController cameraController;

  const CameraScreen({Key? key, required this.cameraController}) : super(key: key);

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  bool _isCameraInitialized = false;


  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      await widget.cameraController.initialize();
      setState(() {
        _isCameraInitialized = true;
      });
    } catch (e) {
      print('Error initializing camera: $e');
      // Handle camera initialization error
    }
  }

    Future<void> _takePicture(BuildContext context) async {
    try {
      XFile imageFile = await widget.cameraController.takePicture();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CapturedImageScreen(imagePath: imageFile.path),
        ),
      );
    } catch (e) {
      print('Error taking picture: $e');
      // Handle error taking picture
    }
  }

  @override
  void dispose() {
    widget.cameraController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    if (!_isCameraInitialized) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: SizedBox.expand(
        child: CameraPreview(widget.cameraController),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _takePicture(context);
        },
        child: Icon(Icons.camera_alt_outlined, size: 50,color: Colors.grey,),
        shape:CircleBorder(side: BorderSide(color: Colors.pink)),
        backgroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }


}





