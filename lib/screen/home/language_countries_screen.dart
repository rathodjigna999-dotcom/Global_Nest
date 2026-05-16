import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../service/api_service.dart';
import '../../widgets/app_background.dart';

class LanguageCountriesScreen extends StatefulWidget {
  final String code;
  final String name;

  const LanguageCountriesScreen({
    super.key,
    required this.code,
    required this.name,
  });

  @override
  State<LanguageCountriesScreen> createState() =>
      _LanguageCountriesScreenState();
}

class _LanguageCountriesScreenState
    extends State<LanguageCountriesScreen> {
  List countries = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchCountries();
  }

  Future<void> fetchCountries() async {
    final response = await http.get(
      Uri.parse(
        "${ApiService.baseUrl}languages/${widget.code}/countries",
      ),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      setState(() {
        countries = data["countries"];
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              Text(
                "${widget.name} Speaking Countries",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              if (loading)
                const CircularProgressIndicator()
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: countries.length,
                    itemBuilder: (context, index) {
                      final country = countries[index];

                      return Card(
                        color: Colors.white10,
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: Image.network(
                            country["flag_png"],
                            width: 40,
                          ),
                          title: Text(
                            country["name_common"],
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          subtitle: Text(
                            country["capital"],
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}