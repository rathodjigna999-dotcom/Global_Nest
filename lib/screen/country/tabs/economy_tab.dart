import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../service/economy_service.dart';

class EconomyTab extends StatefulWidget {
  final String cca2;

  const EconomyTab({
    super.key,
    required this.cca2,
  });

  @override
  State<EconomyTab> createState() =>
      _EconomyTabState();
}

class _EconomyTabState
    extends State<EconomyTab> {

  Map economy = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadEconomyInfo();
  }

  Future<void> loadEconomyInfo() async {

    final data =
    await EconomyService.getEconomyInfo(
      widget.cca2,
    );

    setState(() {

      economy = data;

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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// ================= HEADER =================

          _heroCard(),

          const SizedBox(height: 25),

          /// ================= STATS =================

          Row(
            children: [

              Expanded(
                child: _miniStatCard(
                  "GDP",
                  economy["gdp"] ?? "N/A",
                  Icons.attach_money,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniStatCard(
                  "Growth",
                  economy["gdp_growth"]
                      ?? "N/A",
                  Icons.trending_up,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              Expanded(
                child: _miniStatCard(
                  "Per Capita",
                  economy["gdp_per_capita"]
                      ?? "N/A",
                  Icons.account_balance_wallet,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniStatCard(
                  "Tier",
                  economy["economic_tier"]
                      ?? "N/A",
                  Icons.public,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// ================= INDUSTRIES =================

          _sectionTitle(
            "🏭 Major Industries",
          ),

          const SizedBox(height: 16),

          _chipsSection(
            economy["major_industries"] ?? [],
          ),

          const SizedBox(height: 30),

          /// ================= EXPORTS =================

          _sectionTitle(
            "📤 Major Exports",
          ),

          const SizedBox(height: 16),

          _chipsSection(
            economy["exports"] ?? [],
          ),

          const SizedBox(height: 30),

          /// ================= IMPORTS =================

          _sectionTitle(
            "📥 Major Imports",
          ),

          const SizedBox(height: 16),

          _chipsSection(
            economy["imports"] ?? [],
          ),

          const SizedBox(height: 30),

          /// ================= STOCK EXCHANGE =================

          _glassInfoCard(
            title: "🏦 Stock Exchange",
            value:
            economy["stock_exchange"]
                ?? "N/A",
          ),
        ],
      ),
    );
  }

  /// =========================================================
  /// HERO CARD
  /// =========================================================

  Widget _heroCard() {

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

                Colors.blueAccent
                    .withOpacity(0.35),

                Colors.purpleAccent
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
                Icons.show_chart,
                color: Colors.white,
                size: 42,
              ),

              const SizedBox(height: 18),

              const Text(
                "Economic Overview",

                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                economy["economic_tier"]
                    ?? "N/A",

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "GDP: ${economy["gdp"] ?? "N/A"}",

                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// =========================================================
  /// MINI STAT CARD
  /// =========================================================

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
            color: Colors.blueAccent,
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

  /// =========================================================
  /// SECTION TITLE
  /// =========================================================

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

  /// =========================================================
  /// CHIPS SECTION
  /// =========================================================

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

                Colors.blueAccent
                    .withOpacity(0.25),

                Colors.purpleAccent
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
            item,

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

  /// =========================================================
  /// GLASS INFO CARD
  /// =========================================================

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