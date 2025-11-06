
import 'dart:io';

import 'package:flutter/material.dart';

class CapturedImageScreen extends StatelessWidget {
  final String imagePath;
  const CapturedImageScreen({Key? key, required this.imagePath}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Scaffold(
        appBar: AppBar(title: Text('Captured Image')),
        body: Center(
          child: Image.file(File(imagePath)), // Display the captured image
        ),
      ),
    );
  }
}