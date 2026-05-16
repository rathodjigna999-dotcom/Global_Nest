import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  static const String apiKey = "b1a2a2e27a3d4141abad2859ac334bae";

  static Future<List<dynamic>> fetchWorldNews() async {
    final url = Uri.parse(
      "https://newsapi.org/v2/top-headlines?category=general&language=en&pageSize=10&apiKey=$apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["articles"];
    } else {
      throw Exception("Failed to load news");
    }
  }
}