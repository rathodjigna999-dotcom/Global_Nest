import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_service.dart';

class LanguageService {
  static Future<List> getLanguages(String search) async {
    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}languages?search=$search&limit=300",
      ),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["languages"];
    }

    return [];
  }
}