import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'api_service.dart';

class CountryService {

  /// ================= ALL COUNTRIES =================

  static Future<List> getAllCountries() async {

    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}countries",
      ),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["countries"];
    }

    return [];
  }

  /// ================= COUNTRY DETAIL =================

  static Future<Map> getCountryDetail(
      int countryId,
      ) async {

    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}country-detail/$countryId",
      ),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["country"];
    }

    return {};
  }

  /// ================= SEARCH COUNTRY =================

  // static Future<List> searchCountry(String keyword) async {
  //   final response = await http.get(
  //     Uri.parse(
  //       "${ApiService.baseUrl}countries/search?q=$keyword&region=&limit=10",
  //     ),
  //   );
  //
  //   final data = jsonDecode(response.body);
  //
  //   if (response.statusCode == 200) {
  //     return data["countries"];
  //   }
  //
  //   return [];
  // }


  static Future<List> searchCountry(String keyword) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}countries/search?q=$keyword&region=&limit=10",
      ),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["countries"];
    }

    return [];
  }



  ////Recent searches
  static Future<List> getRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("auth_token")?.trim();
    //final token="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZXhwIjoxNzc4ODI4MTU0fQ==.D3QZIaNysOVL1oQ29DsSgOhDA0LLSkR3gq1iT7nXLOc=";

    print("TOKEN USED: [$token]");

    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}countries/recent-searches"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      return data["recent_searches"];
    }

    return [];
  }

  /// ================= POPULAR COUNTRIES =================

  static Future<List> getPopularCountries() async {
    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}countries/popular?limit=10",
      ),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      return data["popular_countries"];
    }

    return [];
  }
}