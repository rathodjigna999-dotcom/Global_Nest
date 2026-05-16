import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "http://148.113.213.115/countryapi";

  static Future<Map<String, dynamic>> sendOtp({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/register/send-otp"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/register/verify-otp"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "otp": otp,
      }),
    );

    return jsonDecode(response.body);
  }

  //Login
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(response.body);
  }

  //Logout
  static Future<Map<String, dynamic>> logout(String token) async {
    final request = http.Request(
      'POST',
      Uri.parse('$baseUrl/auth/logout'),
    );

    request.headers.addAll({
      'Authorization': 'Bearer ${token.trim()}',
    });

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  //Get all countries
  static Future<List<dynamic>> fetchCountries() async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/countries?page=1&limit=20&region=&sort=name_common&order=ASC",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["countries"];
    } else {
      throw Exception("Failed to load countries");
    }
  }


  //get profile
  static Future<Map<String, dynamic>> getProfile(String token) async {
    final cleanToken = token.trim();

    final response = await http.get(
      Uri.parse("$baseUrl/users/profile"),
      headers: {
        "Authorization": "Bearer $cleanToken",
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    );

    print("TOKEN SENT: $cleanToken");
    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  //update profile
  static Future<Map<String, dynamic>> updateProfile({
    required String token,
    required String name,
    required String bio,
    File? image,
  }) async {
    var request = http.MultipartRequest(
      'PUT',
      Uri.parse("$baseUrl/users/profile"),
    );

    request.headers['Authorization'] = 'Bearer ${token.trim()}';

    request.fields['name'] = name;
    request.fields['bio'] = bio;

    if (image != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'profile_picture',
          image.path,
        ),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    print("UPDATE STATUS: ${response.statusCode}");
    print("UPDATE BODY: ${response.body}");

    print("FIELDS: ${request.fields}");

    for (var file in request.files) {
      print("FILE: ${file.field}");
    }

    return jsonDecode(response.body);
  }
}