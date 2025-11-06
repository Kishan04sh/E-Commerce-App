import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/material.dart';

class WinnerAcution extends StatefulWidget {
  const WinnerAcution({super.key});

  @override
  State<WinnerAcution> createState() => _WinnerAcutionState();
}

class _WinnerAcutionState extends State<WinnerAcution> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Winner',style: AppFonts.textTheme.titleLarge,),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg,size: 22),
      ),

      body: Column(
        children: [
          Container(
            child: Center(child: Text('Winner details show')),
          ),


        ],
      ),
    );
  }
}
