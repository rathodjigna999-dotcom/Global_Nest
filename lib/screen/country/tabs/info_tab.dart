import 'dart:ui';
import 'package:flutter/material.dart';

class InfoTab extends StatelessWidget {
  final Map country;

  const InfoTab({
    super.key,
    required this.country,
  });

  @override
  Widget build(BuildContext context) {

    /// ================= CAPITAL =================

    String capital = "N/A";



    if (country["capital"] != null &&
        country["capital"] is List) {

      capital =
          (country["capital"] as List)
              .map((e) => e.toString())
              .join(", ");
    } else if (country["capital"] != null) {

      capital = country["capital"].toString();
    }

    /// ================= CURRENCY =================

    String currency = "N/A";

    if (country["currencies"] != null &&
        country["currencies"] is Map &&
        country["currencies"].isNotEmpty) {

      final key =
          country["currencies"].keys.first;

      final data =
      country["currencies"][key];

      currency =
      "${data["name"]} (${data["symbol"]})";
    }

    /// ================= LANGUAGES =================

    String languages = "N/A";

    if (country["languages"] != null &&
        country["languages"] is Map) {

      languages =
          (country["languages"] as Map)
              .values
              .map((e) => e.toString())
              .join(", ");
    }

    /// ================= TIMEZONES =================

    String timezones = "N/A";

    if (country["timezones"] != null &&
        country["timezones"] is List) {

      timezones =
          (country["timezones"] as List)
              .map((e) => e.toString())
              .join(", ");
    }

    /// ================= CALLING CODES =================

    String callingCodes = "N/A";

    if (country["calling_codes"] != null &&
        country["calling_codes"] is List) {

      callingCodes =
          (country["calling_codes"] as List)
              .map((e) => e.toString())
              .join(", ");
    }

    /// ================= TLD =================

    String tld = "N/A";

    if (country["tld"] != null &&
        country["tld"] is List) {

      tld =
          (country["tld"] as List)
              .map((e) => e.toString())
              .join(", ");
    }

    /// ================= CONTINENTS =================

    String continents = "N/A";

    if (country["continents"] != null &&
        country["continents"] is List) {

      continents =
          (country["continents"] as List)
              .map((e) => e.toString())
              .join(", ");
    }

    /// ================= BORDERS =================

    List borders = [];

    if (country["borders"] != null &&
        country["borders"] is List) {

      borders = country["borders"];
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// ================= HERO CARD =================

          Container(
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
              BorderRadius.circular(30),

              border: Border.all(
                color: Colors.white24,
              ),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Row(
                  children: [

                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(14),

                      child: Image.network(
                        country["flag_png"] ?? "",

                        height: 60,
                        width: 90,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const Spacer(),

                    Text(
                      country["flag_emoji"]
                          ?? "",

                      style: const TextStyle(
                        fontSize: 40,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Text(
                  country["name_common"]
                      ?? "N/A",

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  country["name_official"]
                      ?? "N/A",

                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          /// ================= QUICK STATS =================

          Row(
            children: [

              Expanded(
                child: _miniCard(
                  "Population",
                  country["population"]
                      .toString(),

                  Icons.people,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniCard(
                  "Area",
                  "${country["area"]} km²",

                  Icons.map,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              Expanded(
                child: _miniCard(
                  "Capital",
                  capital,

                  Icons.location_city,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: _miniCard(
                  "Region",
                  country["region"]
                      ?? "N/A",

                  Icons.public,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// ================= DETAILS =================

          _glassCard(
            "Official Name",
            country["name_official"]
                ?? "N/A",
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Sub Region",
            country["subregion"]
                ?? "N/A",
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Currency",
            currency,
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Languages",
            languages,
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Timezone",
            timezones,
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Calling Code",
            callingCodes,
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Top Level Domain",
            tld,
          ),

          const SizedBox(height: 18),

          _glassCard(
            "Continents",
            continents,
          ),

          const SizedBox(height: 30),

          /// ================= STATUS =================

          const Text(
            "Country Status",

            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          Wrap(
            spacing: 12,
            runSpacing: 12,

            children: [

              _statusChip(
                country["independent"] == true
                    ? "Independent"
                    : "Not Independent",
              ),

              _statusChip(
                country["un_member"] == true
                    ? "UN Member"
                    : "Not UN Member",
              ),

              _statusChip(
                country["landlocked"] == true
                    ? "Landlocked"
                    : "Sea Access",
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// ================= BORDERS =================

          const Text(
            "Border Countries",

            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          borders.isEmpty
              ? const Text(
            "No Borders",

            style: TextStyle(
              color: Colors.white70,
            ),
          )

              : Wrap(
            spacing: 10,
            runSpacing: 10,

            children:
            borders.map<Widget>((border) {

              return Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),

                decoration: BoxDecoration(

                  color: Colors.white10,

                  borderRadius:
                  BorderRadius.circular(30),

                  border: Border.all(
                    color: Colors.white24,
                  ),
                ),

                child: Text(
                  border.toString(),

                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// ================= MINI CARD =================

  Widget _miniCard(
      String title,
      String value,
      IconData icon,
      ) {

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white10,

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

          const SizedBox(height: 16),

          Text(
            title,

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.bold,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }

  /// ================= GLASS CARD =================

  Widget _glassCard(
      String title,
      String value,
      ) {

    return ClipRRect(
      borderRadius:
      BorderRadius.circular(22),

      child: BackdropFilter(

        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
        ),

        child: Container(
          width: double.infinity,

          padding:
          const EdgeInsets.all(20),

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

              Text(
                title,

                style: const TextStyle(
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                value,

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= STATUS CHIP =================

  Widget _statusChip(String text) {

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

            Colors.blueAccent
                .withOpacity(0.18),
          ],
        ),

        borderRadius:
        BorderRadius.circular(30),
      ),

      child: Text(
        text,

        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}