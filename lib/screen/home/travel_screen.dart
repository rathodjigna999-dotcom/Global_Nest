import 'dart:ui';
import 'package:flutter/material.dart';
import '../../widgets/app_background.dart';

class TravelScreen extends StatelessWidget {
  const TravelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 20,
              bottom: 30,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Travel Guide",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                _heroCard(),

                const SizedBox(height: 25),

                _sectionTitle("Visa Info"),

                _infoCard(
                  Icons.description,
                  "Popular Visa-Free Countries",
                  "Thailand, Nepal, Bhutan, Indonesia",
                ),

                _infoCard(
                  Icons.timer,
                  "Visa Processing",
                  "Usually takes 3-15 business days",
                ),

                const SizedBox(height: 20),

                _sectionTitle("Top Destinations"),

                _destinationCard(
                  "Dubai",
                  "Luxury shopping & desert safari",
                  "https://images.unsplash.com/photo-1512453979798-5ea266f8880c",
                ),

                _destinationCard(
                  "Singapore",
                  "Clean city & modern attractions",
                  "https://images.unsplash.com/photo-1525625293386-3f8f99389edd",
                ),

                _destinationCard(
                  "Paris",
                  "Culture, art & iconic landmarks",
                  "https://images.unsplash.com/photo-1502602898657-3e91760cbb34",
                ),

                const SizedBox(height: 20),

                _sectionTitle("Travel Essentials"),

                Row(
                  children: [
                    Expanded(
                      child: _smallCard(
                        Icons.attach_money,
                        "Currency",
                        "Exchange before travel",
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _smallCard(
                        Icons.language,
                        "Language",
                        "Learn basic local phrases",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _smallCard(
                        Icons.health_and_safety,
                        "Safety",
                        "Carry travel insurance",
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _smallCard(
                        Icons.flight_takeoff,
                        "Flights",
                        "Book 45 days earlier",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                _sectionTitle("Emergency Tips"),

                _tipTile("Keep passport photocopy"),
                _tipTile("Save embassy contact numbers"),
                _tipTile("Enable international roaming"),
                _tipTile("Carry emergency cash"),

                const SizedBox(height: 20),

                _sectionTitle("Best Time To Travel"),

                _seasonCard("Summer", "Europe, Switzerland"),
                _seasonCard("Winter", "Dubai, Thailand"),
                _seasonCard("Monsoon", "Bali, Singapore"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _heroCard() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        image: const DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1502920917128-1aa500764ce7",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Colors.black.withOpacity(0.35),
        ),
        child: const Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            "Explore the World",
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: _glass(),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _destinationCard(
      String city,
      String desc,
      String image,
      ) {
    return Container(
      height: 150,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.black.withOpacity(0.35),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(city,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              Text(desc,
                  style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _smallCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _glass(),
      child: Column(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tipTile(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: _glass(),
      child: Row(
        children: [
          const Icon(Icons.check_circle,
              color: Colors.greenAccent),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _seasonCard(String season, String places) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: _glass(),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(season,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          Text(places,
              style: const TextStyle(
                  color: Colors.white70)),
        ],
      ),
    );
  }

  BoxDecoration _glass() {
    return BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white24),
    );
  }
}