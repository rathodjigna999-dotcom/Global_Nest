import 'dart:convert';
import 'package:http/http.dart' as http;

class CountryDetailService {
  static const String baseUrl = "YOUR_BASE_URL";

  static Future<Map<String, dynamic>> getCountryDetails(String cca2) async {
    final response = await http.get(
      Uri.parse("$baseUrl/countries/$cca2"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["country"];
    } else {
      throw Exception("Failed to load country details");
    }
  }
}