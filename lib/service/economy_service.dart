import 'dart:convert';
import 'package:http/http.dart' as http;

import 'api_service.dart';

class EconomyService {

  static Future<Map> getEconomyInfo(
      String cca2,
      ) async {

    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}countries/$cca2/economy",
      ),
    );

    final data = jsonDecode(response.body);

    print(data);

    if (response.statusCode == 200) {

      return data["economy"] ?? {};
    }

    return {};
  }
}