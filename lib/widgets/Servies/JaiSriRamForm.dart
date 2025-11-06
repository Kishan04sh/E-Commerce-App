import 'package:flutter/material.dart';
import '../../Colors/app_colors.dart';

class Jaisriramform extends StatefulWidget {
  final String phoneNumber;

  Jaisriramform({required this.phoneNumber});

  @override
  State<Jaisriramform> createState() => _JaisriramformState();
}

class _JaisriramformState extends State<Jaisriramform> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(
          'ADD NEW SERVICES',
          style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: AppColors.lightWhiteBg),
        ),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
      ),

      body: Center(
        child: Text('Phone Number: ${widget.phoneNumber}'),
      ),

    );
  }
}
