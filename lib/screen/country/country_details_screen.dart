import 'dart:ui';
import 'package:flutter/material.dart';

import '../../service/country_detail_service.dart';
import 'tabs/economy_tab.dart';
import 'tabs/education_tab.dart';
import 'tabs/info_tab.dart';
import 'tabs/travel_tab.dart';

class CountryDetailScreen extends StatefulWidget {
  final Map country;

  const CountryDetailScreen({
    super.key,
    required this.country,
  });

  @override
  State<CountryDetailScreen> createState() =>
      _CountryDetailScreenState();
}

class _CountryDetailScreenState
    extends State<CountryDetailScreen> {

  Map countryData = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCountryDetails();
  }

  Future<void> loadCountryDetails() async {
    final data = await CountryDetailService.getCountryDetails(
      widget.country["cca2"],
    );

    setState(() {
      countryData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    print(widget.country);


    final countryData = widget.country["country"] ?? widget.country;

    /// Currency
    String currency = "N/A";

    if (widget.country["currencies"] != null) {

      final key =
          widget.country["currencies"]
              .keys
              .first;

      final data =
      widget.country["currencies"][key];

      currency =
      "${data["name"]} (${data["symbol"]})";
    }

    /// Languages
    String languages = "N/A";

    if (widget.country["languages"] != null) {

      languages =
          (widget.country["languages"] as Map)
              .values
              .join(", ");
    }

    return DefaultTabController(
      length: 5,

      child: Scaffold(
        backgroundColor: Colors.black,

        body: NestedScrollView(

          headerSliverBuilder:
              (context, innerBoxIsScrolled) {

            return [

              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                backgroundColor: Colors.black,

                /// FLAG HEADER
                flexibleSpace: FlexibleSpaceBar(

                  title: Text(
                    widget.country["name_common"]
                        ?? "",

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  background: Stack(
                    fit: StackFit.expand,

                    children: [

                      /// FLAG
                      Image.network(
                        widget.country["flag_png"]
                            ?? "",

                        fit: BoxFit.cover,
                      ),

                      /// BLUR
                      BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 12,
                          sigmaY: 12,
                        ),

                        child: Container(
                          color: Colors.black
                              .withOpacity(0.4),
                        ),
                      ),

                      /// DARK OVERLAY
                      Container(
                        decoration: BoxDecoration(

                          gradient: LinearGradient(
                            begin:
                            Alignment.topCenter,

                            end:
                            Alignment.bottomCenter,

                            colors: [

                              Colors.transparent,

                              Colors.black
                                  .withOpacity(0.8),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// TABS
                bottom: const TabBar(
                  isScrollable: true,

                  indicatorColor:
                  Colors.blueAccent,

                  labelColor:
                  Colors.blueAccent,

                  unselectedLabelColor:
                  Colors.white,

                  tabs: [

                    Tab(text: "Info"),

                    Tab(text: "Travel"),

                    Tab(text: "Education"),

                    Tab(text: "Economy"),

                    Tab(text: "Facts"),
                  ],
                ),
              ),
            ];
          },

          /// TAB VIEW
          body: TabBarView(
            children: [

              /// INFO TAB
              InfoTab(
                country: widget.country,
              ),


              /// TRAVEL TAB
              TravelTab(
                cca2: widget.country["cca2"],
              ),

              /// EDUCATION TAB
              EducationTab(
                cca2: widget.country["cca2"],
              ),

              /// ECONOMY TAB
              EconomyTab(
                cca2: widget.country["cca2"],
              ),

              /// FACTS TAB
              SingleChildScrollView(
                padding:
                const EdgeInsets.all(16),

                child: Column(
                  children: [

                    _glassCard(

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Interesting Facts",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                            height: 20,
                          ),

                          _fact(
                            "🌍 Region: ${widget.country["region"]}",
                          ),

                          _fact(
                            "🏙 Capital: ${widget.country["capital"]}",
                          ),

                          _fact(
                            "👥 Population: ${widget.country["population"]}",
                          ),

                          _fact(
                            "📏 Area: ${widget.country["area"]} km²",
                          ),

                          _fact(
                            "🪙 Currency: $currency",
                          ),

                          _fact(
                            "🗣 Languages: $languages",
                          ),

                          _fact(
                            "🌎 Continents: ${(widget.country["continents"] ?? []).join(", ")}",
                          ),

                          _fact(
                            widget.country["independent"] == 1
                                ? "✅ Independent Country"
                                : "❌ Not Independent",
                          ),

                          _fact(
                            widget.country["un_member"] == 1
                                ? "🌐 UN Member"
                                : "❌ Not UN Member",
                          ),

                          _fact(
                            widget.country["landlocked"] == 1
                                ? "🚫 Landlocked Country"
                                : "🌊 Has Sea Access",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// FACT ITEM
  Widget _fact(String text) {

    return Padding(
      padding:
      const EdgeInsets.only(bottom: 15),

      child: Text(
        text,

        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
        ),
      ),
    );
  }

  /// GLASS CARD
  Widget _glassCard({
    required Widget child,
  }) {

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

          child: child,
        ),
      ),
    );
  }
}