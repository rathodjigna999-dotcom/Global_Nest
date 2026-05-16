import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../service/education_service.dart';

class EducationTab extends StatefulWidget {

  final String cca2;

  const EducationTab({
    super.key,
    required this.cca2,
  });

  @override
  State<EducationTab> createState() =>
      _EducationTabState();
}

class _EducationTabState
    extends State<EducationTab> {

  Map education = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadEducationInfo();
  }

  Future<void> loadEducationInfo() async {

    final data =
    await EducationService
        .getEducationInfo(
      widget.cca2,
    );

    setState(() {

      education = data;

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

          /// ================= HERO CARD =================

          _heroCard(),

          const SizedBox(height: 25),

          /// ================= STATS =================

          Row(
            children: [

              Expanded(
                child: _miniStatCard(
                  "Literacy",
                  education["literacy_rate"]
                      ?? "N/A",
                  Icons.menu_book,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniStatCard(
                  "School Years",
                  education["school_years"]
                      .toString(),
                  Icons.school,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              Expanded(
                child: _miniStatCard(
                  "Universities",
                  education["university_count"]
                      .toString(),
                  Icons.account_balance,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniStatCard(
                  "Education",
                  "Modern",
                  Icons.auto_stories,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// ================= SYSTEM =================

          _glassInfoCard(
            title: "📚 Education System",
            value:
            education["education_system"]
                ?? "N/A",
          ),

          const SizedBox(height: 30),

          /// ================= UNIVERSITIES =================

          _sectionTitle(
            "🏛 Top Universities",
          ),

          const SizedBox(height: 16),

          _chipsSection(
            education["notable_universities"]
                ?? [],
          ),

          const SizedBox(height: 30),

          /// ================= FREE EDUCATION =================

          _glassInfoCard(
            title: "🎓 Free Education",
            value:
            education["free_education"]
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

                Colors.green
                    .withOpacity(0.35),

                Colors.teal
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
                Icons.school,
                color: Colors.white,
                size: 42,
              ),

              const SizedBox(height: 18),

              const Text(
                "Education Overview",

                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                education["literacy_rate"]
                    ?? "N/A",

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "National Literacy Rate",

                style: TextStyle(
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
            color: Colors.greenAccent,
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

                Colors.green
                    .withOpacity(0.25),

                Colors.teal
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