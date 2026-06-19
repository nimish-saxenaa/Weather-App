import 'package:flutter/material.dart';
import '../Functions/data_maker.dart';
import 'add_new_city.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  bool isSubmitted = false;
  bool isTapped = false;
  GeoCodingService geoCoder = GeoCodingService();
  dynamic geoCoderResponse;
  Future<void> dataGenerate(String cityName) async {
    geoCoderResponse = await geoCoder.geoCoding(cityName);
  }

  dynamic weatherData;
  dynamic dailyData;
  dynamic airData;
  dynamic hourlyData;
  Future<void> loadDataForList({
    required double latitude,
    required double longitude,
  }) async {
    WeatherService dataMaker = WeatherService(
      latitude: latitude,
      longitude: longitude,
    );
    weatherData = await dataMaker.getWeatherData();
    dailyData = await dataMaker.getDailyData();
    airData = await dataMaker.getAirData();
    hourlyData = await dataMaker.getHourlyData();
  }

  void pushToNewScreen() {
    setState(() {
      isTapped = false;
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return AddNewCityScreen(
            weatherData: weatherData,
            dailyData: dailyData,
            airData: airData,
            hourlyData: hourlyData,
          );
        },
      ),
    );
    setState(() {
      isTapped= false;
    });
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Hero(
                      tag: 'TextField',
                      child: Material(
                        color: Colors.transparent,
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 7.5,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            color: Color.fromARGB(100, 40, 40, 40),

                          ),
                          child: TextField(
                            textCapitalization: TextCapitalization.words,
                            controller: _controller,
                            cursorColor: Colors.blueAccent,
                            autofocus: true,
                            onChanged: (value) {
                              setState(() {
                                isSubmitted = false;
                              });
                            },
                            onSubmitted: (value) async {
                              await dataGenerate(value);
                              setState(() {
                                isSubmitted = true;

                              });
                            },
                            decoration: InputDecoration(
                              suffixIcon: _controller.text.isNotEmpty
                                  ? IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _controller.clear();
                                          isSubmitted = false;
                                        });
                                      },
                                      icon: Icon(Icons.close),
                                    )
                                  : null,
                              icon: Icon(Icons.search, size: 25),
                              hint: Text(
                                "Search",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xff565656),
                                ),
                              ),
                              border: InputBorder.none,
                              fillColor: Color.fromARGB(100, 26, 26, 26),
                              focusColor: Color.fromARGB(100, 26, 26, 26),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 15,
                        right: 15,
                        bottom: 15,
                      ),
                      child: Text(
                        "cancel",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                children: isSubmitted
                    ? List.generate(geoCoderResponse.length, (index) {
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                setState(() {
                                  isTapped = true;
                                });
                                double latitude = geoCoderResponse[index]['lat'];
                                double longitude = geoCoderResponse[index]['lon'];
                                await loadDataForList(
                                  latitude: latitude,
                                  longitude: longitude,
                                );
                                pushToNewScreen();
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 7.5,
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 7.5,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "${geoCoderResponse[index]['name']}, ${geoCoderResponse[index]['state']}, ${geoCoderResponse[index]['country']}",
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ),
                                    Icon(Icons.arrow_forward_ios_sharp, size: 20),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 20),
                              child: Divider(
                                height: 3,
                                color: Colors.grey.shade900,
                              ),
                            ),
                          ],
                        );
                      })
                    : [],
              ),
            ],
          ),
        ),
        isTapped ? Container(
            color: Colors.black.withAlpha(80),
            child: Container(color: Colors.black.withAlpha(80),child: Center(child: CircularProgressIndicator()))): Container()
        ],

      ),
    );
  }
}
