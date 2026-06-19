import 'package:flutter/material.dart';
import 'package:weather_app/Functions/functions.dart';
import 'trans_circular_box.dart';
import 'weather_row_column.dart';
import 'weather_column_row.dart';
import 'aqi_gradient_strip.dart';
import 'trans_square_box.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AddNewScreen extends StatelessWidget {
  const AddNewScreen({
    super.key,
    required this.allData,
    this.currentPageNo = 0,
  });
  final Map<dynamic, dynamic> allData;
  final int currentPageNo;
  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final height = MediaQuery.heightOf(context);
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: height / 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 5,
                              right: 30,
                              left: 30,
                            ),
                            child: Text(
                              "${allData['weatherData']['main']['temp'].round()}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 92,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            "°",
                            style: TextStyle(
                              fontSize: 69,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        "${allData['weatherData']['weather'][0]['main']}  ${allData['dailyData']['list'][0]['temp']['min'].round()}°/${allData['dailyData']['list'][0]['temp']['max'].round()}° Air Quality: ${indiaAQIFromOpenWeather(allData['airData'])} -\n${advisory(toShow: allData['toShow'], aqi: indiaAQIFromOpenWeather(allData['airData']))}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 7.5),
                    ],
                  ),
                ],
              ),
            ),
            TransCircularBox(
              hour: hour,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    allData['hourlyData']['list'].length + 1,
                        (index) {
                      if (index == 0) {
                        return WeatherRowColumn(
                          temp: allData['weatherData']['main']['temp']
                              .round(),
                          time: "Now",
                          icon: allData['weatherData']['weather'][0]['icon'],
                        );
                      } else {
                        return WeatherRowColumn(
                          temp: allData['hourlyData']['list'][index -
                              1]['main']['temp']
                              .round(),
                          time:
                          allData['hourlyData']['list'][index -
                              1]['dt_txt'],
                          icon:
                          allData['hourlyData']['list'][index -
                              1]['weather'][0]['icon'],
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
            TransCircularBox(
              hour: hour,
              child: Column(
                children: List.generate(
                  allData['dailyData']['list'].length + 1,
                      (index) {
                    return index != 6
                        ? WeatherColumnRow(
                      data: allData['dailyData']['list'][index],
                    )
                        : Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(
                                alpha: 0.15,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(30),
                              ),
                              border: BoxBorder.all(
                                color: Colors.white54.withValues(
                                  alpha: 0.3,
                                ),
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {},
                              child: Text(
                                "15-Day Weather Forecast",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            TransCircularBox(
              hour: hour,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Air quality",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      Icon(Icons.chevron_right, color: Colors.white70),
                    ],
                  ),
                  Divider(color: Colors.white24, thickness: 1.1),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                          "${advisory(toShow: allData['toShow'], aqi: indiaAQIFromOpenWeather(allData['airData']))} ",
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text:
                          '${indiaAQIFromOpenWeather(allData['airData'])}',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 13),
                    child: Text(
                      advisoryLong(
                        indiaAQIFromOpenWeather(allData['airData']),
                      ),
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                  AqiGradientStrip(toShow: allData['toShow']),
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TransSquareBox(
                    hour: hour,
                    icon: FontAwesomeIcons.solidSun,
                    midText: 'UV',
                    botBig: '0',
                    botSmall: 'Very Weak',
                  ),
                  SizedBox(width: 15),
                  TransSquareBox(
                    hour: hour,
                    icon: FontAwesomeIcons.temperatureHigh,
                    midText: 'Feels like',
                    botBig:
                    '${allData['weatherData']['main']['feels_like'].round()}°',
                    botSmall: '',
                  ),
                  SizedBox(width: 15),
                  TransSquareBox(
                    hour: hour,
                    icon: FontAwesomeIcons.droplet,
                    midText: 'Humidity',
                    botBig:
                    '${allData['weatherData']['main']['humidity'].round()}%',
                    botSmall: '',
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  TransSquareBox(
                    hour: hour,
                    icon: FontAwesomeIcons.wind,
                    midText: 'Wind',
                    botBig:
                    '${allData['weatherData']['wind']['speed']}',
                    botSmall: 'km/h',
                  ),
                  SizedBox(width: 15),
                  TransSquareBox(
                    hour: hour,
                    icon: FontAwesomeIcons.wind,
                    midText: 'Air pressure',
                    botBig:
                    '${allData['weatherData']['main']['pressure']}',
                    botSmall: 'hPa',
                  ),
                  SizedBox(width: 15),
                  TransSquareBox(
                    hour: hour,
                    icon: FontAwesomeIcons.solidEye,
                    midText: 'Visibility',
                    botBig:
                    '${allData['weatherData']['visibility'] / 1000}',
                    botSmall: 'km',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
