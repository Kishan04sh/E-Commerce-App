import 'package:flutter/material.dart';

class CustomEditBtn extends StatelessWidget {
  final IconData iconData;
  final Color iconColor;
  final Color textColor;
  final String buttonText;
  final VoidCallback onPressed;

  const CustomEditBtn({
    Key? key,
    required this.iconData,
    required this.iconColor,
    required this.textColor,
    required this.buttonText,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.pink,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            buttonText,
            style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: onPressed,
            icon: Icon(iconData, color: iconColor),
          ),
        ],
      ),
    );
  }
}
