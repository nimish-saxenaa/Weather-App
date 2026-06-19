import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:weather_app/Constants/constants.dart';
import 'package:weather_app/Custom Widgets/weather_screen.dart';
import 'package:weather_app/Functions/functions.dart';
import '../Functions/data_maker.dart';
import 'manage_cities.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.initialPage = 0, this.firstTime = false});
  final int initialPage;
  final bool firstTime;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final double widgetHeight = 100;
  bool isScrolled = false;
  late double divideBy = !isScrolled? 1.8 : 2;
  final Box box = Hive.box('weatherApp');
  final ScrollController scrollController = ScrollController();
  late final PageController pageController = PageController(
    initialPage: widget.initialPage,
  );
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    scrollController.addListener(() {
      if (scrollController.offset > 50 && !isScrolled) {
        setState(() {
          isScrolled = true;
        });
      } else if (scrollController.offset <= 50 && isScrolled) {
        setState(() {
          isScrolled = false;
        });
      }
    });
    allDataList = box.get('allDataList', defaultValue: emptyAllDataList);
    allDataList.isEmpty ? loadDataForList() : null;
    widget.firstTime ? refreshAllDataList() : null;
    currentIndex = widget.initialPage;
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

  Future<void> loadDataForList() async {
    dynamic weatherData;
    dynamic dailyData;
    dynamic airData;
    dynamic hourlyData;
    LocationService location = LocationService();
    final position = await location.getCurrentPosition();
    WeatherService dataMaker = WeatherService(
      latitude: position.latitude,
      longitude: position.longitude,
    );
    weatherData = await dataMaker.getWeatherData();
    dailyData = await dataMaker.getDailyData();
    airData = await dataMaker.getAirData();
    hourlyData = await dataMaker.getHourlyData();
    addDataToList(
      weatherData: weatherData,
      dailyData: dailyData,
      airData: airData,
      hourlyData: hourlyData,
    );
  }

  Future<void> refreshAllDataList() async {
    final Box box = Hive.box('weatherApp');
    for (int i = 0; i < allDataList.length; i++) {
      double lat;
      double lon;
      if (i != 0) {
        lat = allDataList[i]['weatherData']['coord']['lat'];
        lon = allDataList[i]['weatherData']['coord']['lon'];
      } else {
        LocationService locationService = LocationService();
        final Position pos = await locationService.getCurrentPosition();
        lat = pos.latitude;
        lon = pos.longitude;
      }
      WeatherService weatherService = WeatherService(
        latitude: lat,
        longitude: lon,
      );
      allDataList[i] = await weatherService.getMap0fData();
    }
    box.put('allDataList', allDataList);
    setState(() {});
  }

  Future<void> refreshCurrentPageData(int i) async {
    final Box box = Hive.box('weatherApp');
    double lat;
    double lon;
    if (i != 0) {
      lat = allDataList[i]['weatherData']['coord']['lat'];
      lon = allDataList[i]['weatherData']['coord']['lon'];
    } else {
      LocationService locationService = LocationService();
      final Position pos = await locationService.getCurrentPosition();
      lat = pos.latitude;
      lon = pos.longitude;
    }
    WeatherService weatherService = WeatherService(
      latitude: lat,
      longitude: lon,
    );
    allDataList[i] = await weatherService.getMap0fData();
    box.put('allDataList', allDataList);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double statusHeight = MediaQuery.of(context).padding.top;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          allDataList.isNotEmpty
              ? "${allDataList[currentIndex]['weatherData']?['name']}"
              : "",
          style: TextStyle(fontSize: 23),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ManageCitiesScreen();
                  },
                ),
              );
            },
            icon: FaIcon(
              FontAwesomeIcons.list,
              size: 20,
            ), //Icon(Icons.playlist_add, size: 35),
          ),
          IconButton(
            onPressed: () {},
            icon: FaIcon(FontAwesomeIcons.gear, size: 20),
          ),
          SizedBox(width: 15),
        ],
      ),
      body: Hero(
        transitionOnUserGestures: true,
        tag: 'screen$currentIndex',
        child: Material(
          color: Colors.transparent,
          child: Stack(
            alignment: AlignmentGeometry.topLeft,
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
              PageView.builder(
                controller: pageController,
                itemCount: allDataList.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return WeatherScreen(
                    allData: allDataList[index],
                    currentPageNo: index,
                    onRefresh: () async {
                      await refreshCurrentPageData(currentIndex);
                    },
                    statusHeight: statusHeight,
                    scrollController: scrollController,
                  );
                },
              ),
              Positioned(
                top: !isScrolled ? kToolbarHeight + statusHeight - widgetHeight / 1.8 : kToolbarHeight + statusHeight - widgetHeight / 2,
                child: SizedBox(
                  height: widgetHeight,
                  child: AnimatedSwitcher(
                    duration: Duration(milliseconds: 1000),
                    child: !isScrolled
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(allDataList.length, (
                              index,
                            ) {
                              if (index == 0) {
                                return index == currentIndex
                                    ? Padding(
                                        padding: const EdgeInsets.only(
                                          right: 1.5,
                                          left: 15,
                                        ),
                                        child: Icon(
                                          CupertinoIcons.location_fill,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Padding(
                                        padding: const EdgeInsets.only(
                                          right: 1.5,
                                          left: 15,
                                        ),
                                        child: Icon(
                                          CupertinoIcons.location_fill,
                                          size: 14,
                                          color: Colors.white.withAlpha(70),
                                        ),
                                      );
                              } else {
                                return index == currentIndex
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 1.5,
                                        ),
                                        child: Icon(
                                          Icons.circle,
                                          size: 7,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 1.5,
                                        ),
                                        child: Icon(
                                          Icons.circle,
                                          size: 7,
                                          color: Colors.white.withAlpha(70),
                                        ),
                                      );
                              }
                            }),
                          )
                        : Container(
                            color: Colors.white.withAlpha(70),
                            width: MediaQuery.widthOf(context),
                            height: 1.5,
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*

 */
