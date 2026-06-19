import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/Constants/constants.dart';
import 'package:weather_app/Custom Widgets/aqi_gradient_strip.dart';

String getForecastLabel(int dt) {
  DateTime date = DateTime.fromMillisecondsSinceEpoch(dt * 1000);
  DateTime now = DateTime.now();

  DateTime today = DateTime(now.year, now.month, now.day);
  DateTime forecast = DateTime(date.year, date.month, date.day);

  String datePart = DateFormat('d MMM').format(date); // 28 Feb

  if (forecast == today) {
    return "$datePart Today";
  } else if (forecast == today.add(Duration(days: 1))) {
    return "$datePart Tomorrow";
  } else {
    String weekday = DateFormat('EEE').format(date); // Monday
    return "$datePart $weekday";
  }
}

String advisory({required int aqi, required List<dynamic> toShow}) {
  if (aqi < 50) {
    toShow[0] = true;
    return "Good";
  } else if (aqi < 100) {
    toShow[1] = true;
    return "Satisfactory";
  } else if (aqi < 200) {
    toShow[2] = true;
    return "Moderate";
  } else if (aqi < 300) {
    toShow[3] = true;
    return "Poor";
  } else if (aqi < 400) {
    toShow[4] = true;
    return "Very Poor";
  } else if (aqi < 500) {
    toShow[5] = true;
    return "Severe";
  } else {
    toShow[6] = true;
    return "Hazardous";
  }
}

String advisoryLong(int aqi) {
  if (aqi < 50) {
    return "Air quality is good. No precautions are needed for normal outdoor activity.";
  } else if (aqi < 50) {
    return "Air quality is acceptable. However, unusually sensitive people should consider reducing prolonged outdoor exertion.";
  } else if (aqi < 200) {
    return "Air quality is unhealthy for sensitive groups. People with respiratory or heart conditions should limit outdoor activity.";
  } else if (aqi < 300) {
    return "Air quality is unhealthy. Everyone should consider reducing prolonged or heavy outdoor exertion.";
  } else if (aqi < 400) {
    return "Air quality is very unhealthy. Everyone should avoid prolonged outdoor activity.";
  } else if (aqi < 500) {
    return "Air quality is severely poor. Everyone should avoid outdoor activity and limit time outside as much as possible.";
  } else {
    return "Air quality is hazardous. Everyone should avoid all outdoor activity and remain indoors.";
  }
}

List<dynamic> aqiList(int aqi) {
  final List<dynamic> list = [];

  list.add(advisory(aqi: aqi, toShow: []));
  list.add(advisoryLong(aqi));
  list.add(aqi);

  return list;
}

int indiaAQIFromOpenWeather(Map<dynamic, dynamic> data) {
  final comp = data["list"][0]["components"];

  double pm25 = (comp["pm2_5"] ?? 0).toDouble();
  double pm10 = (comp["pm10"] ?? 0).toDouble();
  double o3 = (comp["o3"] ?? 0).toDouble();
  double no2 = (comp["no2"] ?? 0).toDouble();
  double so2 = (comp["so2"] ?? 0).toDouble();
  double co = (comp["co"] ?? 0).toDouble() / 1000.0; // µg→mg

  double interp(double c, double blo, double bhi, double ilo, double ihi) {
    return (ihi - ilo) / (bhi - blo) * (c - blo) + ilo;
  }

  double aqiPM25(double c) {
    if (c <= 30) return interp(c, 0, 30, 0, 50);
    if (c <= 60) return interp(c, 30, 60, 50, 100);
    if (c <= 90) return interp(c, 60, 90, 100, 200);
    if (c <= 120) return interp(c, 90, 120, 200, 300);
    if (c <= 250) return interp(c, 120, 250, 300, 400);
    return interp(c, 250, 350, 400, 500);
  }

  double aqiPM10(double c) {
    if (c <= 50) return interp(c, 0, 50, 0, 50);
    if (c <= 100) return interp(c, 50, 100, 50, 100);
    if (c <= 250) return interp(c, 100, 250, 100, 200);
    if (c <= 350) return interp(c, 250, 350, 200, 300);
    if (c <= 430) return interp(c, 350, 430, 300, 400);
    return interp(c, 430, 600, 400, 500);
  }

  double aqiO3(double c) {
    if (c <= 50) return interp(c, 0, 50, 0, 50);
    if (c <= 100) return interp(c, 50, 100, 50, 100);
    if (c <= 168) return interp(c, 100, 168, 100, 200);
    if (c <= 208) return interp(c, 168, 208, 200, 300);
    if (c <= 748) return interp(c, 208, 748, 300, 400);
    return interp(c, 748, 1000, 400, 500);
  }

  double aqiNO2(double c) {
    if (c <= 40) return interp(c, 0, 40, 0, 50);
    if (c <= 80) return interp(c, 40, 80, 50, 100);
    if (c <= 180) return interp(c, 80, 180, 100, 200);
    if (c <= 280) return interp(c, 180, 280, 200, 300);
    if (c <= 400) return interp(c, 280, 400, 300, 400);
    return interp(c, 400, 600, 400, 500);
  }

  double aqiSO2(double c) {
    if (c <= 40) return interp(c, 0, 40, 0, 50);
    if (c <= 80) return interp(c, 40, 80, 50, 100);
    if (c <= 380) return interp(c, 80, 380, 100, 200);
    if (c <= 800) return interp(c, 380, 800, 200, 300);
    if (c <= 1600) return interp(c, 800, 1600, 300, 400);
    return interp(c, 1600, 2000, 400, 500);
  }

  double aqiCO(double c) {
    if (c <= 1) return interp(c, 0, 1, 0, 50);
    if (c <= 2) return interp(c, 1, 2, 50, 100);
    if (c <= 10) return interp(c, 2, 10, 100, 200);
    if (c <= 17) return interp(c, 10, 17, 200, 300);
    if (c <= 34) return interp(c, 17, 34, 300, 400);
    return interp(c, 34, 50, 400, 500);
  }

  final aqiValues = [
    aqiPM25(pm25),
    aqiPM10(pm10),
    aqiO3(o3),
    aqiNO2(no2),
    aqiSO2(so2),
    aqiCO(co),
  ];

  return aqiValues.reduce((a, b) => a > b ? a : b).round();
}
/*
String getTime(dynamic time) {
  // DateTime of api data in
  DateTime utcTime = DateTime.parse(time).add(Duration(seconds: 19800));
  /*DateTime timeNow = DateTime.now();
  final diff = utcTime.difference(timeNow).inMilliseconds;
  if (diff < 1800000) {
    utcTime = utcTime.add(Duration(seconds: 1800));
  } else if (diff < 3600000) {
    utcTime = utcTime.subtract(Duration(seconds: 1800));
  } else {
    utcTime = utcTime.add(Duration(seconds: 1800));
  }*/
  return DateFormat('h:mm a').format(utcTime);
}*/

String getTime(dynamic time) {
  String timeString = time.toString();
  if (!timeString.endsWith('Z')) {
    timeString += 'Z';
  }

  DateTime utcTime = DateTime.parse(timeString);
  DateTime localTime = utcTime.toLocal();
  print(localTime);

  DateTime nextHourLocal = DateTime(
    localTime.year,
    localTime.month,
    localTime.day,
    localTime.hour,
  );

  return DateFormat('h:mma').format(nextHourLocal);
}

bool isDataUpdated(dynamic time) {
  if (time == "Now") {
    return true;
  }
  DateTime utcTime = DateTime.parse(time).add(Duration(seconds: 19800));
  DateTime timeNow = DateTime.now();
  final diff = utcTime.difference(timeNow).inSeconds;
  if (diff < 0) {
    return false;
  } else {
    return true;
  }
}

List<Widget> listOfDotGrad({required List<dynamic> toShow}) {
  List<Widget> listDotGrad = [];
  int itemToShow = 0;
  int itemColor = 0;
  for (int index = 0; index < 11; index++) {
    if (index % 2 == 0) {
      if (index == 0) {
        itemToShow++;
        itemColor++;
        listDotGrad.add(
          AqiDot(
            color: airQualityColor[itemColor - 1],
            show: toShow[itemToShow - 1],
            left: false,
          ),
        );
      } else {
        itemToShow++;
        itemColor++;
        listDotGrad.add(
          AqiDot(
            color: airQualityColor[itemColor - 1],
            show: toShow[itemToShow - 1],
          ),
        );
      }
    } else {
      if (index == 1) {
        listDotGrad.add(
          GradientPart(
            first: airQualityColor[itemColor - 1],
            second: airQualityColor[itemColor],
            left: true,
            right: toShow[itemToShow],
          ),
        );
      } else if (index == 9) {
        listDotGrad.add(
          GradientPart(
            first: airQualityColor[itemColor - 1],
            second: airQualityColor[itemColor],
            left: toShow[itemToShow],
            right: true,
          ),
        );
      } else {
        listDotGrad.add(
          GradientPart(
            first: airQualityColor[itemColor - 1],
            second: airQualityColor[itemColor],
            left: toShow[itemToShow - 1],
            right: toShow[itemToShow],
          ),
        );
      }
    }
  }
  return listDotGrad;
}

List<Color> colorAsTime({int noOfColor=3}) {
  //Morning
  int hour = DateTime.now().hour;
  List<Color> list;
  if (hour >= 5 && hour < 9) {
    list = [
      Color(0xFF1C82FF),
      Color(0xFFCEC76F),
      Color(0xFF56CCF2),
    ];
  } else if (hour >= 9 && hour < 17) {
    list = [
      Color(0xFF1C82FF),
      Color(0xFF56CCF2),
      Color(0xFF1C82FF),

    ];
  } else if (hour >= 17 && hour < 20) {
    list = [
      Color(0xFFFD56C8),
      Color(0xFFF38142),
      Color(0xFFFD56C8),
    ];
  } else {
    list = [
      Color(0xFF0B1D3A),
      Color(0xFF1B3C73),
      Color(0xFF0B1D3A),
    ];
  }
  if(noOfColor==2){
    list.removeAt(0);
  }
  return list;
}
