import 'package:flutter/material.dart';
import 'package:weather_app/Constants/constants.dart';
import 'package:weather_app/Custom%20Widgets/add_new_screen.dart';
import 'package:weather_app/Functions/functions.dart';
import 'package:weather_app/Screens/home_screen.dart';
import 'package:hive/hive.dart';

class AddNewCityScreen extends StatefulWidget {
  const AddNewCityScreen({
    super.key,
    required this.weatherData,
    required this.dailyData,
    required this.airData,
    required this.hourlyData,
  });

  final dynamic weatherData;
  final dynamic dailyData;
  final dynamic airData;
  final dynamic hourlyData;

  @override
  State<AddNewCityScreen> createState() => _AddNewCityScreenState();
}

class _AddNewCityScreenState extends State<AddNewCityScreen> {
  int currentIndex = 0;
  final Box box = Hive.box('weatherApp');
  final PageController pageController = PageController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Future<void> addDataToList({
    required dynamic weatherData,
    required dynamic dailyData,
    required dynamic airData,
    required dynamic hourlyData,
  }) async {
    allDataList.add({
      'weatherData': weatherData,
      'dailyData': dailyData,
      'airData': airData,
      'hourlyData': hourlyData,
      'toShow': [false, false, false, false, false, false, false],
    });
    box.put('allDataList', allDataList);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(25),
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                ),
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  "${widget.weatherData['name']}",
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                addDataToList(
                  weatherData: widget.weatherData,
                  dailyData: widget.dailyData,
                  airData: widget.airData,
                  hourlyData: widget.hourlyData,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return HomeScreen(initialPage: allDataList.length - 1);
                    },
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(25),
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                ),
                child: Text(
                  "Add",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colorAsTime(),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          AddNewScreen(
            allData: {
              'weatherData': widget.weatherData,
              'dailyData': widget.dailyData,
              'airData': widget.airData,
              'hourlyData': widget.hourlyData,
              'toShow': [false, false, false, false, false, false, false],
            },
          ),
        ],
      ),
    );
  }
}
