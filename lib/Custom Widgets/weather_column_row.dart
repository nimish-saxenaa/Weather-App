import 'package:flutter/material.dart';
import 'package:weather_app/Functions/functions.dart';


class WeatherColumnRow extends StatelessWidget {
  const WeatherColumnRow({super.key, this.data});
  final dynamic data;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Expanded(
            child: Text(
              getForecastLabel(data['dt']),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,

              ),

            ),
          ),
          Image.asset(
            "assets/${data['weather'][0]['icon']}.png",
            scale: 20,
          ),
          SizedBox(
            width: 110,
            child: Row(
              mainAxisAlignment:MainAxisAlignment.end,
              children: [
                Text(
                  "${data['temp']['min'].round()}°/${data['temp']['max'].round()}°",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
