import 'package:flutter/material.dart';

class CircularCustomBtn extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Icon? icon;
  final Color? color;

  const CircularCustomBtn({
    required this.text,
    required this.onPressed,
    this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    Color buttonColor = color ?? Theme.of(context).primaryColor;

    return Padding(
      padding: EdgeInsets.all(5.0), // Adjust the margin as needed
      child: Container(
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: TextButton(
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) icon!,
              if (icon != null) SizedBox(width: 8.0),
              Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
