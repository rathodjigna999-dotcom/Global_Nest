import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../service/travel_service.dart';

class TravelTab extends StatefulWidget {

  final String cca2;

  const TravelTab({
    super.key,
    required this.cca2,
  });

  @override
  State<TravelTab> createState() =>
      _TravelTabState();
}

class _TravelTabState
    extends State<TravelTab> {

  Map travel = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadTravelInfo();
  }

  Future<void> loadTravelInfo() async {

    final data =
    await TravelService
        .getTravelInfo(
      widget.cca2,
    );

    setState(() {

      travel = data;

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {

      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final info =
        travel;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          _heroCard(info),

          const SizedBox(height: 25),

          Row(
            children: [

              Expanded(
                child: _miniStatCard(
                  "Safety",
                  info["safety_level"]
                      ?? "N/A",
                  Icons.security,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniStatCard(
                  "Emergency",
                  info["emergency_number"]
                      ?? "N/A",
                  Icons.phone,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          _sectionTitle(
            "📍 Popular Places",
          ),

          const SizedBox(height: 16),

          _chipsSection(
            info["popular_places"]
                ?? [],
          ),

          const SizedBox(height: 30),

          const SizedBox(height: 30),

          _glassInfoCard(
            title: "💰 Currency Tip",

            value:
            info["currency_tip"]
                ?? "N/A",
          ),

          const SizedBox(height: 20),

          _glassInfoCard(
            title: "🗣 Language Tip",

            value:
            info["language_tip"]
                ?? "N/A",
          ),

          const SizedBox(height: 30),

          _sectionTitle(
            "🏥 Health Tips",
          ),

          const SizedBox(height: 16),

          _chipsSection(
            info["health_tips"]
                ?? [],
          ),

          _glassInfoCard(
            title: "✈ Visa Requirement",
            value:
            info["visa_required"]
                ?? "N/A",
          ),

          const SizedBox(height: 20),

          _glassInfoCard(
            title: "☀ Best Time Visit",
            value:
            info["best_time_visit"]
                ?? "N/A",
          ),
        ],
      ),
    );
  }

  Widget _heroCard(Map info) {

    return ClipRRect(
      borderRadius:
      BorderRadius.circular(28),

      child: BackdropFilter(

        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
        ),

        child: Container(
          width: double.infinity,

          padding:
          const EdgeInsets.all(24),

          decoration: BoxDecoration(

            gradient: LinearGradient(
              colors: [

                Colors.orange
                    .withOpacity(0.35),

                Colors.redAccent
                    .withOpacity(0.20),
              ],
            ),

            borderRadius:
            BorderRadius.circular(28),

            border: Border.all(
              color: Colors.white24,
            ),
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const Icon(
                Icons.flight_takeoff,
                color: Colors.white,
                size: 42,
              ),

              const SizedBox(height: 18),

              const Text(
                "Travel Guide",

                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                info["best_time_visit"]
                    ?? "N/A",

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniStatCard(
      String title,
      String value,
      IconData icon,
      ) {

    return Container(
      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color:
        Colors.white.withOpacity(0.08),

        borderRadius:
        BorderRadius.circular(22),

        border: Border.all(
          color: Colors.white24,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Icon(
            icon,
            color: Colors.orange,
          ),

          const SizedBox(height: 18),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {

    return Text(
      title,

      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _chipsSection(List items) {

    return Wrap(
      spacing: 12,
      runSpacing: 12,

      children: items.map<Widget>((item) {

        return Container(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),

          decoration: BoxDecoration(

            gradient: LinearGradient(
              colors: [

                Colors.orange
                    .withOpacity(0.25),

                Colors.redAccent
                    .withOpacity(0.18),
              ],
            ),

            borderRadius:
            BorderRadius.circular(30),

            border: Border.all(
              color: Colors.white24,
            ),
          ),

          child: Text(
            item.toString(),

            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _glassInfoCard({
    required String title,
    required String value,
  }) {

    return Container(
      width: double.infinity,

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color:
        Colors.white.withOpacity(0.08),

        borderRadius:
        BorderRadius.circular(24),

        border: Border.all(
          color: Colors.white24,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}