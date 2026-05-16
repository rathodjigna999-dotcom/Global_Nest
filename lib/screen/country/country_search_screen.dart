import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:global_app/service/country_service.dart';
import 'package:global_app/widgets/app_background.dart';
import 'country_details_screen.dart';

class CountrySearchScreen extends StatefulWidget {
  const CountrySearchScreen({super.key});

  @override
  State<CountrySearchScreen> createState() => _CountrySearchScreenState();
}

class _CountrySearchScreenState extends State<CountrySearchScreen> {
  List countries = [];
  bool isLoading = false;
  String query = "";
  List recentSearches = [];

  @override
  void initState() {
    super.initState();
    loadRecentSearches();
  }

  Future<void> loadRecentSearches() async {
    final data = await CountryService.getRecentSearches();

    setState(() {
      recentSearches = data;
    });

    print("RECENT: $recentSearches");
  }
  Future<void> searchCountries(String value) async {
    if (value.isEmpty) {
      setState(() {
        countries = [];
      });
      return;
    }

    final result = await CountryService.searchCountry(value);

    print("SEARCH RESULT: $result");

    final recent = await CountryService.getRecentSearches();

    print("RECENT: $recent");

    setState(() {
      countries = result;
      recentSearches = recent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [

              /// SEARCH BAR
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  onChanged: (val) {
                    query = val;
                    searchCountries(val);
                  },
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search country...",
                    hintStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.white70,
                    ),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.08),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              /// LOADING
              if (isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )

              /// EMPTY
              else if (countries.isEmpty && query.isNotEmpty)
                const Expanded(
                  child: Center(
                    child: Text(
                      "No countries found",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                )

              /// DEFAULT MESSAGE
              else if (query.isEmpty)
                  Expanded(
                    child: ListView(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            "Recent Searches",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        ...recentSearches.map((item) {
                          return  ListTile(
                            leading: const Icon(
                              Icons.history,
                              color: Colors.white70,
                            ),
                            title: Text(
                              item["query"],
                              style: const TextStyle(color: Colors.white),
                            ),
                            subtitle: Text(
                              item["created_at"],
                              style: const TextStyle(color: Colors.white54),
                            ),
                            onTap: () {
                              searchCountries(item["query"]);
                            },
                          );
                        }).toList(),
                      ],
                    ),
                  )

                /// RESULT LIST
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: countries.length,
                      itemBuilder: (context, index) {
                        final c = countries[index];

                        return Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                c["flag_png"],
                                width: 45,
                                height: 30,
                                fit: BoxFit.cover,
                              ),
                            ),

                            title: Text(
                              c["name_common"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Text(
                              c["capital"] ?? "No Capital",
                              style: const TextStyle(
                                color: Colors.white70,
                              ),
                            ),

                            trailing: Text(
                              c["flag_emoji"] ?? "🌍",
                              style: const TextStyle(fontSize: 22),
                            ),

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      CountryDetailScreen(country: c),
                                ),
                              );
                            },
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