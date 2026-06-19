import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class TransSquareBox extends StatelessWidget {
  const TransSquareBox({
    super.key,
    required this.icon,
    required this.midText,
    required this.botBig,
    required this.botSmall,
    required this.hour
  });
  final IconData icon;
  final String midText;
  final String botBig;
  final String botSmall;
  final int hour;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 100,
        margin: EdgeInsets.symmetric(vertical: 7.5),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: hour >= 5 && hour < 20
              ? Colors.black.withValues(alpha: 0.23)
              : Colors.white.withValues(alpha: 0.1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FaIcon(icon, size: 18,),

            Text(midText, style: TextStyle(color: Colors.white54, fontSize: 11)),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "$botBig ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(
                    text: botSmall,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}