import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:global_app/service/favourite_service.dart';
import 'package:global_app/widgets/app_background.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  List favourites = [];
  bool isLoading = true;
  String token = "";

  Future<void> removeFromFavourite(String cca2) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null) return;

    bool success = await FavouriteService.removeFavourite(
      token: token,
      cca2: cca2,
    );

    if (success) {
      setState(() {
        favourites.removeWhere(
              (item) => item["cca2"] == cca2,
        );
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadTokenAndFavourites();
  }

  Future<void> loadTokenAndFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString("token") ?? "";

    final data = await FavouriteService.getFavourites(token);

    setState(() {
      favourites = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "My Favourites",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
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
                  : favourites.isEmpty
                  ? const Center(
                child: Text(
                  "No favourites yet",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: favourites.length,
                itemBuilder: (context, index) {
                  final fav = favourites[index];

                  return Container(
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
                              ClipRRect(
                                borderRadius:
                                BorderRadius.circular(6),
                                child: Image.network(
                                  fav["flag_png"],
                                  width: 45,
                                  height: 30,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Text(
                                  fav["name_common"],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  removeFromFavourite(fav["cca2"]);
                                },
                                icon: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                ),
                              )
                            ],
                          ),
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
    );
  }
}