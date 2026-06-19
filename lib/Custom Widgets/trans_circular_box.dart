import 'package:flutter/material.dart';
import 'package:weather_app/Functions/functions.dart';

class TransCircularBox extends StatelessWidget {
  const TransCircularBox({super.key, required this.child, required this.hour});
  final Widget child;
  final int hour;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 7.5),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: hour >= 5 && hour < 20
            ? Colors.black.withValues(alpha: 0.23)
            : Colors.white.withValues(alpha: 0.1),
      ),
      child: child,
    );
  }
}
