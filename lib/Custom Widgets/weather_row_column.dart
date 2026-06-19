import 'package:flutter/material.dart';
import 'package:weather_app/Functions/functions.dart';

class WeatherRowColumn extends StatelessWidget {
  WeatherRowColumn({
    super.key,
    required this.temp,
    required this.time,
    required this.icon,
  });
  final dynamic temp;
  final dynamic time;
  final String icon;
  late final bool showEmptyCol = isDataUpdated(time);
  @override
  Widget build(BuildContext context) {

    return showEmptyCol
        ? Padding(
            padding: EdgeInsets.only(left: 0, right: time != "Now" ? 12 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  time != "Now" ? getTime(time) : time,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Image.asset("assets/$icon.png", scale: 20),
                ),
                Stack(
                  alignment: AlignmentGeometry.topRight,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        "$temp",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    Text(
                      "°",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        : SizedBox();
  }
}
