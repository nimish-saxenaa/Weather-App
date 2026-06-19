import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LocationService {
  Future<Position> getCurrentPosition() async {
    final perm = await Geolocator.requestPermission();
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      throw Exception("Location permission denied");
    }
    return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.low);
  }
}

class WeatherService {
  WeatherService({required this.latitude, required this.longitude});
  final String _apikey = "d86ff8f4ddb5ec23ccf96fbeb0fdac1d";
  final double latitude;
  final double longitude;

  Future<Map<dynamic,dynamic>> getWeatherData() async {
    final link = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?lat=$latitude&lon=$longitude&appid=$_apikey&units=metric",
    );
    final response = await http.get(link);
    if (response.statusCode != 200) {
      throw Exception("Request failed: ${response.statusCode}");
    }
    return jsonDecode(response.body);
  }

  Future<Map<dynamic,dynamic>> getAirData() async {
    final link = Uri.parse(
      "https://api.openweathermap.org/data/2.5/air_pollution?lat=$latitude&lon=$longitude&appid=$_apikey&units=metric",
    );
    final response = await http.get(link);
    if (response.statusCode != 200) {
      throw Exception("Request failed: ${response.statusCode}");
    }
    return jsonDecode(response.body);
  }

  Future<Map<dynamic,dynamic>> getDailyData() async {
    final link = Uri.parse(
      'https://api.openweathermap.org/data/2.5/forecast/daily?lat=$latitude&lon=$longitude&cnt=6&appid=$_apikey&units=metric',
    );
    final response = await http.get(link);
    if (response.statusCode != 200) {
      throw Exception("Request failed: ${response.statusCode}");
    }
    return jsonDecode(response.body);
  }

  Future<Map<dynamic,dynamic>> getHourlyData() async {
    final link = Uri.parse(
      "https://pro.openweathermap.org/data/2.5/forecast/hourly?lat=$latitude&lon=$longitude&cnt=24&appid=$_apikey&units=metric",
    );
    final response = await http.get(link);
    if (response.statusCode != 200) {
      throw Exception("Request failed: ${response.statusCode}");
    }
    return jsonDecode(response.body);
  }

  Future<Map<dynamic,dynamic>> getMap0fData() async{
    return {
      'weatherData': await getWeatherData(),
      'airData': await getAirData(),
      'dailyData': await getDailyData(),
      'hourlyData': await getHourlyData(),
      'toShow': [false, false, false, false, false, false, false]
    };
  }
}


class GeoCodingService{

  final String _apikey = "d86ff8f4ddb5ec23ccf96fbeb0fdac1d";

  Future<dynamic> geoCoding(String cityName) async {
    final cityLink = Uri.parse(
      "http://api.openweathermap.org/geo/1.0/direct?q=$cityName&limit=5&appid=$_apikey",
    );
    final response = await http.get(cityLink);
    if (response.statusCode != 200) {
      throw Exception("Request failed: ${response.statusCode}");
    }
    return jsonDecode(response.body);
  }
}

//"36bc3c58593ed310f432528150c952e6";

