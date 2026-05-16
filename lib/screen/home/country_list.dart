import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:global_app/service/api_service.dart';
import 'package:global_app/service/favourite_service.dart';
import 'package:global_app/widgets/app_background.dart';

import '../country/country_details_screen.dart';

class CountryList extends StatefulWidget {
  const CountryList({super.key});

  @override
  State<CountryList> createState() => _CountryListState();
}

class _CountryListState extends State<CountryList> {
  List countries = [];
  bool isLoading = true;
  String token = "";
  Set<int> favouriteIds = {};

  @override
  void initState() {
    super.initState();
    //loadToken();
    loadCountries();
  }

  Future<void> loadFavouriteStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null) return;

    final favourites = await FavouriteService.getFavourites(token);

    setState(() {
      favouriteIds = favourites
          .map<int>((fav) => int.parse(fav["id"].toString()))
          .toSet();
    });
  }  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();

    token = prefs.getString("token") ?? "";

    print("TOKEN: $token");

    setState(() {});
  }

  Future<void> loadCountries() async {
    try {
      final data = await ApiService.fetchCountries();

      setState(() {
        countries = data;
        isLoading = false;
      });
      await loadFavouriteStatus();

    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  // Future<void> addToFavourite(int countryId) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final token = prefs.getString("token");
  //
  //   print("TOKEN FOR FAV: $token");
  //
  //   if (token == null || token.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("Session expired. Please login again")),
  //     );
  //     return;
  //   }
  //
  //   bool success = await FavouriteService.addFavourite(
  //     token: token,
  //     countryId: countryId,
  //   );
  //
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(
  //         success
  //             ? "Added to favourites"
  //             : "Failed to add favourite",
  //       ),
  //     ),
  //   );
  // }

  Future<void> addToFavourite(int countryId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null || token.isEmpty) return;

    bool success = await FavouriteService.addFavourite(
      token: token,
      countryId: countryId,
    );

    if (success) {
      setState(() {
        favouriteIds.add(countryId);
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? "Added to favourites"
              : "Failed",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "All Countries",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: isLoading
                  ? const Center(
                child: CircularProgressIndicator(),
              )
                  : ListView.builder(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 90,
                ),
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  return _countryCard(countries[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _countryCard(Map country) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CountryDetailScreen(
              country: country,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 10,
              sigmaY: 10,
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Colors.white24,
                ),
              ),
              child: Row(
                children: [

                  /// FLAG
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      country["flag_png"],
                      width: 45,
                      height: 30,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 15),

                  /// NAME
                  Expanded(
                    child: Text(
                      country["name_common"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),

                  /// FAV + ARROW
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          addToFavourite(
                            int.parse(country["id"].toString()),
                          );
                        },
                        icon: Icon(
                          favouriteIds.contains(
                            int.parse(country["id"].toString()),
                          )
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                      ),

                      const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white54,
                        size: 16,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:global_app/service/api_service.dart';
// import 'package:global_app/widgets/app_background.dart';
//
// import '../country/country_details_screen.dart';
//
// class CountryList extends StatefulWidget {
//   const CountryList({super.key});
//
//   @override
//   State<CountryList> createState() => _CountryListState();
// }
//
// class _CountryListState extends State<CountryList> {
//   List countries = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     loadCountries();
//   }
//
//   Future<void> loadCountries() async {
//     try {
//       final data = await ApiService.fetchCountries();
//
//       setState(() {
//         countries = data;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AppBackground(
//       child: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//
//             const Text(
//               "All Countries",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 decoration: TextDecoration.none,
//
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             Expanded(
//               child: isLoading
//                   ? const Center(
//                 child: CircularProgressIndicator(),
//               )
//                   : ListView.builder(
//                 padding: const EdgeInsets.only(
//                   left: 16,
//                   right: 16,
//                   bottom: 90,
//                 ),
//                 itemCount: countries.length,
//                 itemBuilder: (context, index) {
//                   return _countryCard(countries[index]);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _countryCard(Map country) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => CountryDetailScreen(
//               country: country,
//             ),
//           ),
//         );
//       },
//
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(18),
//
//           child: BackdropFilter(
//             filter: ImageFilter.blur(
//               sigmaX: 10,
//               sigmaY: 10,
//             ),
//
//             child: Container(
//               padding: const EdgeInsets.all(16),
//
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.08),
//                 borderRadius: BorderRadius.circular(18),
//                 border: Border.all(
//                   color: Colors.white24,
//                 ),
//               ),
//
//               child: Row(
//                 children: [
//
//                   /// FLAG
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(6),
//
//                     child: Image.network(
//                       country["flag_png"],
//                       width: 45,
//                       height: 30,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//
//                   const SizedBox(width: 15),
//
//                   /// NAME
//                   Expanded(
//                     child: Text(
//                       country["name_common"],
//
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         decoration: TextDecoration.none,
//                       ),
//                     ),
//                   ),
//
//                   /// ARROW
//                   const Icon(
//                     Icons.arrow_forward_ios,
//                     color: Colors.white54,
//                     size: 16,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }