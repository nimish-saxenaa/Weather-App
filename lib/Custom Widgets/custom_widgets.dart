import 'package:flutter/material.dart';









class TransSquareBox extends StatelessWidget {
  const TransSquareBox({
    super.key,
    required this.icon,
    required this.midText,
    required this.botBig,
    required this.botSmall,
  });
  final IconData icon;
  final String midText;
  final String botBig;
  final String botSmall;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 7.5),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: Colors.black26.withValues(alpha: 0.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            Text(midText, style: TextStyle(color: Colors.grey, fontSize: 10)),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "$botBig ",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  TextSpan(
                    text: botSmall,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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


