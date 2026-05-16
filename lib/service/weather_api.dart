import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> fetchWeather(String city) async {
  final apiKey = "1970b5b40ad216e54399749f2e7c34fd";

  final url =
      "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

  final response = await http.get(Uri.parse(url));

  print("API RESPONSE +++++++++++");
  print(response.body); // DEBUG

  if (response.statusCode == 200) {
    final data = json.decode(response.body);

    if (data["cod"] != 200) {
      throw Exception(data["message"]);
    }

    return data;
  } else {
    throw Exception("Failed to load weather");
  }
}