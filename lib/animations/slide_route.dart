// lib/animations/slide_route.dart

import 'package:flutter/material.dart';

class SlideRoute extends PageRouteBuilder {
  final Widget page;
  final AxisDirection direction;

  SlideRoute({required this.page, required this.direction})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            Offset begin;
            Offset end;

            switch (direction) {
              case AxisDirection.up:
                begin = Offset(0.0, 1.0);
                end = Offset.zero;
                break;
              case AxisDirection.down:
                begin = Offset(0.0, -1.0);
                end = Offset.zero;
                break;
              case AxisDirection.left:
                begin = Offset(1.0, 0.0);
                end = Offset.zero;
                break;
              case AxisDirection.right:
                begin = Offset(-1.0, 0.0);
                end = Offset.zero;
                break;
            }

            var tween = Tween<Offset>(begin: begin, end: end).chain(
              CurveTween(curve: Curves.ease),
            );

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        );
}
