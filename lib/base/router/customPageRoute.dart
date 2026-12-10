import 'package:flutter/material.dart';

class CustomPageRoute extends PageRouteBuilder {
  final WidgetBuilder builder;
  CustomPageRoute({required this.builder, super.settings})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) =>
            builder(context),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // const begin = Offset(0, 0.6);
          // const end = Offset.zero;
          // const curve = Curves.easeOutExpo;
          // var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          // var offsetAnimation = animation.drive(tween);
          return FadeTransition(opacity: animation, child: child);
        },
      );
}
