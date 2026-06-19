import 'package:flutter/material.dart';
import 'package:weather_app/Constants/constants.dart';
import 'package:weather_app/Functions/functions.dart';
import 'package:weather_app/Screens/home_screen.dart';
import 'package:weather_app/Screens/search_screen.dart';
import 'package:weather_app/Custom Widgets/saved_location_card.dart';

class ManageCitiesScreen extends StatelessWidget {
  const ManageCitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text("Manage cities", style: TextStyle(fontSize: 18),),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SearchScreen();
                    },
                  ),
                );
              },
              child: Hero(
                tag: 'TextField',
                child: Material(
                  color: Colors.black,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 7.5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                      color: Color.fromARGB(100, 40, 40, 40),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Icon(Icons.search, size: 25),
                        ),
                        Text(
                          "Search",
                          style: TextStyle(fontSize: 20, color: Color(0xff565656)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ...List.generate(allDataList.length, (index) {
              return GestureDetector(
                onTap: () {
                  final pageNo = index;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomeScreen(initialPage: pageNo),
                    ),
                  );
                },
                child: Hero(
                  transitionOnUserGestures: true,
                  tag: 'screen$index',
                  child: Material(
                    color: Colors.black,
                    child: SavedLocationCard(
                      locName: "${allDataList[index]['weatherData']?['name']}",
                      airQuality:
                      'Air Quality: ${indiaAQIFromOpenWeather(allDataList[index]['airData']!)} - ${advisory(aqi: indiaAQIFromOpenWeather(allDataList[index]['airData']!), toShow: allDataList[index]['toShow'])}',
                      temp:
                      "${allDataList[index]['weatherData']?['main']['temp'].round()}",
                      condition:
                      '${allDataList[index]['weatherData']?['weather'][0]['main']}',
                    ),
                  ),
                ),
              );
            }),
            SizedBox(height: kToolbarHeight,)
          ],
        ),
      ),
    );
  }
}
