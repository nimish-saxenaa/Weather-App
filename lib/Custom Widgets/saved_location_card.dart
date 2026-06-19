import 'package:flutter/material.dart';
import 'package:weather_app/Functions/functions.dart';

class SavedLocationCard extends StatelessWidget {
  const SavedLocationCard({
    super.key,
    required this.locName,
    required this.airQuality,
    required this.temp,
    required this.condition,
  });
  final String locName;
  final String airQuality;
  final String temp;
  final String condition;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 7.5),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        gradient: LinearGradient(
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
          colors: colorAsTime(noOfColor: 2),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  locName,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.clip,
                  maxLines: 1,
                ),
              ),
              Text(
                "$temp°",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                airQuality,
                style: TextStyle(fontSize: 17),
              ),

              Text(
                condition,
                style: TextStyle(fontSize: 17),
              ),
            ],
          ),
        ],
      ),
    );
  }
}