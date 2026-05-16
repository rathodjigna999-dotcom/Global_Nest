import 'dart:convert';
import 'package:http/http.dart' as http;

class FavouriteService {
  static const String baseUrl =
      "http://148.113.213.115/countryapi";

  static Future<bool> addFavourite({
    required String token,
    required int countryId,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/favourites'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        "country_id": countryId,
      }),
    );

    print("Favourite Response: ${response.body}");

    if (response.statusCode == 201 || response.statusCode == 200) {
      return true;
    }

    return false;
  }

  static Future<List> getFavourites(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/favourites'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["favourites"];
    }

    return [];
  }

  static Future<bool> removeFavourite({
    required String token,
    required String cca2,
  }) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/favourites/$cca2'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    print("REMOVE RESPONSE: ${response.body}");

    return response.statusCode == 200;
  }

  static Future<bool> checkFavourite({
    required String token,
    required String cca2,
  }) async {
    final response = await http.get(
      Uri.parse('$baseUrl/favourites/check/$cca2'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["is_favourite"] ?? false;
    }

    return false;
  }
}