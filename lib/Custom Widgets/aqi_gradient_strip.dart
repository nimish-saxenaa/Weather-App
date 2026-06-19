import 'package:flutter/material.dart';
import 'package:weather_app/Functions/functions.dart';

class AqiDot extends StatelessWidget {
  const AqiDot({
    super.key,
    this.show = false,
    required this.color,
    this.left = true,
    this.right = true,
  });
  final bool show;
  final Color color;
  final bool left;
  final bool right;
  @override
  Widget build(BuildContext context) {
    return show
        ? Container(
            width: 8,
            height: 8,
            margin: EdgeInsets.only(left: left ? 4 : 0, right: right ? 4 : 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: color,
            ),
          )
        : Container();
  }
}

class GradientPart extends StatelessWidget {
  const GradientPart({
    super.key,
    required this.first,
    required this.second,
    this.left = false,
    this.right = false,
  });
  final Color first;
  final Color second;
  final bool left;
  final bool right;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.horizontal(
            left: left ? Radius.circular(6) : Radius.circular(0),
            right: right ? Radius.circular(6) : Radius.circular(0),
          ),
          gradient: LinearGradient(colors: [first, second]),
        ),
      ),
    );
  }
}

class AqiGradientStrip extends StatelessWidget {
  const AqiGradientStrip({super.key, required this.toShow});
  final List<dynamic> toShow;
  @override
  Widget build(BuildContext context) {
    return Row(children: listOfDotGrad(toShow: toShow));
  }
}
