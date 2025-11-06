import 'package:flutter/material.dart';

class ListTileWithShadow extends StatelessWidget {
  final Widget leading;
  final Widget title;
  final Function() onTap;

  const ListTileWithShadow({
    Key? key,
    required this.leading,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 0.5,
              blurRadius: 2,
              offset: Offset(0, 2), // changes position of shadow
            ),
          ],
        ),
        child: ListTile(
          leading: leading,
          title: title,
          onTap: onTap,
        ),
      ),
    );
  }
}