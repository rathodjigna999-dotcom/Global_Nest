import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:global_app/screen/home/country_list.dart';
import 'package:global_app/screen/home/favourite_screen.dart';
import 'package:global_app/screen/home/language_search_screen.dart';
import 'package:global_app/screen/home/travel_screen.dart';
import 'package:global_app/widgets/app_background.dart';
import '../../service/country_service.dart';
import '../../service/news_service.dart';
import '../../service/weather_api.dart';
import '../country/country_search_screen.dart';
import '../profile/profile_screen.dart';
import 'cureency_converter_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'language_fact_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  Map<String, dynamic>? weatherData;
  bool isLoading = true;
  List popularCountries = [];

  List newsList = [];
  bool newsLoading = true;

  Future<void> loadNews() async {
    try {
      final data = await NewsService.fetchWorldNews();

      setState(() {
        newsList = data;
        newsLoading = false;
      });
    } catch (e) {
      setState(() {
        newsLoading = false;
      });
    }
  }


  
  Future<void> openUrl(String url) async {
    if (url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("News link not available"),
        ),
      );
      return;
    }

    final Uri uri = Uri.parse(url);

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Could not open link"),
        ),
      );
      print("Launch Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    loadWeather();
    loadPopularCountries();
    loadNews();
  }

  Future<void> loadPopularCountries() async {
    final data = await CountryService.getPopularCountries();

    setState(() {
      popularCountries = data;
    });
  }

  void loadWeather() async {
    try {
      final data = await fetchWeather("Ahmedabad");
      setState(() {
        weatherData = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [
        
            //BACKGROUND
            // Positioned.fill(
            //   child: Image.network(
            //     "https://images.unsplash.com/photo-1462331940025-496dfbfc7564",
            //     fit: BoxFit.cover,
            //   ),
            // ),
            //
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.40)),
            ),
        
            // TOP GLOW
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 260,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blueAccent.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
        
            //CENTER GLOW
            Positioned.fill(
              child: Center(
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.blue.withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
        
            /// PAGE CONTENT
            SafeArea(child: _getPage()),
        
            ///  BOTTOM NAV
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 65,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _navItem(Icons.home, 0),
                        _navItem(Icons.search, 1),
                        _navItem(Icons.favorite_border, 2),
                        _navItem(Icons.person_outline, 3),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///  PAGE SWITCH
  Widget _getPage() {
    switch (selectedIndex) {
      case 0:
        return _homeUI();
      case 1:
        return const CountrySearchScreen();
      case 2:
        return const FavouriteScreen();
      case 3:
        return const ProfileScreen();
      default:
        return _homeUI();
    }
  }


  /// HOME UI
  Widget _homeUI() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                //Icon(Icons.menu, color: Colors.white),
                //Icon(Icons.notifications_none, color: Colors.white),
              ],
            ),
          ),

          /// TITLE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Global Nest",
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// SEARCH
          GestureDetector(
            onTap: () {
              setState(() => selectedIndex = 1);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white24),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.white70),
                  SizedBox(width: 10),
                  Text("Search country...", style: TextStyle(color: Colors.white70)),
                  Spacer(),
                  //Icon(Icons.tune, color: Colors.white70),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// WEATHER
          _weatherCard(),

          const SizedBox(height: 20),



          /// QUICK ACTIONS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               // _quickItem(Icons.public, "Countries",(){}),
                _quickItem(
                  Icons.public,
                  "Countries",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CountryList(),
                      ),
                    );
                  },
                ),
               // _quickItem(Icons.currency_exchange, "Currency"),
                _quickItem(
                  Icons.currency_exchange,
                  "Currency",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CurrencyConverterScreen(),
                      ),
                    );
                  },
                ),

                //_quickItem(Icons.language, "Language",(){}),
                _quickItem(
                  Icons.language,
                  "Language",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LanguageSearchScreen(),
                      ),
                    );
                  },
                ),

                _quickItem(
                  Icons.flight,
                  "Travel",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TravelScreen(),
                      ),
                    );
                  },
                ),              ],
            ),
          ),

          const SizedBox(height: 20),

          _popularCountriesSection(),

          const SizedBox(height: 20),

          /// 📊 STATS
         // _statsSection(),

          //const SizedBox(height: 20),

          /// 📰 NEWS
          _newsSection(),

          const SizedBox(height: 30),

          /// 🌍 GLOBE
          Center(
            child: Container(
              height: 230,
              width: 230,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withOpacity(0.2),
                    blurRadius: 80,
                    spreadRadius: 25,
                  ),
                ],
                image: const DecorationImage(
                  image: NetworkImage(
                    "https://cdn.pixabay.com/photo/2011/12/14/12/11/earth-11015_1280.jpg",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }

  /// 🌤 WEATHER CARD
  ///
  ///
  ///
  Widget _weatherCard() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (weatherData == null) {
      return const Text(
        "Weather not available",
        style: TextStyle(color: Colors.red),
      );
    }

    final city = weatherData!["name"];
    final temp = weatherData!["main"]["temp"];
    final condition = weatherData!["weather"][0]["main"];
    final humidity = weatherData!["main"]["humidity"];
    final wind = weatherData!["wind"]["speed"];

    /// 🔥 Dynamic icon
    IconData weatherIcon;
    if (condition == "Rain") {
      weatherIcon = Icons.grain;
    } else if (condition == "Clouds") {
      weatherIcon = Icons.cloud;
    } else if (condition == "Smoke") {
      weatherIcon = Icons.blur_on;
    } else {
      weatherIcon = Icons.wb_sunny;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.08),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// TOP ROW
          Row(
            children: [
              Icon(weatherIcon, color: Colors.orange, size: 30),
              const SizedBox(width: 12),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(city,
                      style: const TextStyle(color: Colors.white)),
                  Text(
                    "${temp.toStringAsFixed(1)}°C | $condition",
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),

              const Spacer(),
              const Icon(Icons.location_on, color: Colors.white70),
            ],
          ),

          const SizedBox(height: 15),

          /// EXTRA DETAILS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Humidity: $humidity%",
                  style: const TextStyle(color: Colors.white70)),
              Text("Wind: ${wind} m/s",
                  style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }


  // Widget _weatherCard() {
  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: 16),
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(20),
  //       color: Colors.white.withOpacity(0.08),
  //       border: Border.all(color: Colors.white24),
  //     ),
  //     child: Row(
  //       children: const [
  //         Icon(Icons.wb_sunny, color: Colors.orange, size: 30),
  //         SizedBox(width: 12),
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text("Rajkot", style: TextStyle(color: Colors.white)),
  //             Text("32°C | Sunny", style: TextStyle(color: Colors.white70)),
  //           ],
  //         ),
  //         Spacer(),
  //         Icon(Icons.location_on, color: Colors.white70),
  //       ],
  //     ),
  //   );
  // }

  /// 📊 STATS
  Widget _statsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _statCard("195", "Countries"),
          _statCard("8B+", "Population"),
          _statCard("\$100T", "Economy"),
        ],
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.08),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  /// 📰 NEWS
  Widget _newsSection() {
    if (newsLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "World News 📰",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: newsList.length,
            itemBuilder: (context, index) {
              final news = newsList[index];

              return _newsCard(
                news["title"] ?? "No Title",
                news["urlToImage"] ?? "https://via.placeholder.com/300",
                news["url"] ?? "",
              );
            },
          ),
        ),
      ],
    );
  }


  Widget _newsCard(String title, String image, String url) {
    return GestureDetector(
      onTap: () => openUrl(url),
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage(image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.black.withOpacity(0.4),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              title,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
  /// NAV ITEM
  Widget _navItem(IconData icon, int index) {
    return IconButton(
      onPressed: () {
        setState(() => selectedIndex = index);
      },
      icon: Icon(
        icon,
        color: selectedIndex == index
            ? Colors.blueAccent
            : Colors.white70,
      ),
    );
  }

  /// QUICK ITEM
  Widget _quickItem(
      IconData icon,
      String label,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.08),
              border: Border.all(color: Colors.white24),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
                color: Colors.white70,
                fontSize: 11),
          ),
        ],
      ),
    );
  }


  Widget _popularCountriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Popular Countries 🔥",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 125,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: popularCountries.length,
            itemBuilder: (context, index) {
              final country = popularCountries[index];

              return Container(
                width: 160,
                margin: const EdgeInsets.only(left: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      country["flag_png"],
                      height: 35,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      country["name_common"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      country["capital"],
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      "👁 ${country["view_count"]}",
                      style: const TextStyle(
                        color: Colors.orange,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}










// // import 'dart:math';
// // import 'dart:ui';
// // import 'package:flutter/material.dart';
// //
// // import '../country/country_search_screen.dart';
// //
// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});
// //
// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }
// //
// // class _HomeScreenState extends State<HomeScreen> {
// //
// //   int selectedIndex = 0;
// //
// //   final List<Widget> pages = [
// //     const Center(child: Text("Home", style: TextStyle(color: Colors.white))),
// //     const CountrySearchScreen(),
// //     const Center(child: Text("Favorites", style: TextStyle(color: Colors.white))),
// //     const Center(child: Text("Profile", style: TextStyle(color: Colors.white))),
// //   ];
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Stack(
// //         children: [
// //
// //           /// 🌌 MAIN SPACE BACKGROUND (BEST MATCH)
// //           Positioned.fill(
// //             child: Image.network(
// //               "https://images.unsplash.com/photo-1462331940025-496dfbfc7564",
// //               fit: BoxFit.cover,
// //             ),
// //           ),
// //
// //           /// 🌑 DARK OVERLAY (DEPTH)
// //           Positioned.fill(
// //             child: Container(color: Colors.black.withOpacity(0.40)),
// //           ),
// //
// //           /// 🔵 TOP BLUE LIGHT (IMPORTANT)
// //           Positioned(
// //             top: 0,
// //             left: 0,
// //             right: 0,
// //             child: Container(
// //               height: 260,
// //               decoration: BoxDecoration(
// //                 gradient: LinearGradient(
// //                   colors: [
// //                     Colors.blueAccent.withOpacity(0.3),
// //                     Colors.transparent,
// //                   ],
// //                   begin: Alignment.topCenter,
// //                   end: Alignment.bottomCenter,
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           /// 🌟 CENTER RADIAL GLOW (MATCH IMAGE FEEL)
// //           Positioned.fill(
// //             child: Center(
// //               child: Container(
// //                 width: 300,
// //                 height: 300,
// //                 decoration: BoxDecoration(
// //                   shape: BoxShape.circle,
// //                   gradient: RadialGradient(
// //                     colors: [Colors.blue.withOpacity(0.1), Colors.transparent],
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           /// 📱 UI CONTENT
// //           SafeArea(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //
// //                 /// HEADER
// //                 Padding(
// //                   padding: const EdgeInsets.all(16),
// //                   child: Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: const [
// //                       Icon(Icons.menu, color: Colors.white),
// //                       Icon(Icons.notifications_none, color: Colors.white),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 /// TITLE
// //                 const Padding(
// //                   padding: EdgeInsets.symmetric(horizontal: 16),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         "Global Country",
// //                         style: TextStyle(
// //                           color: Colors.white,
// //                           fontSize: 26,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                       SizedBox(height: 4),
// //                       // Text(
// //                       //   "Explore the World",
// //                       //   style: TextStyle(color: Colors.white70),
// //                       // ),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 20),
// //
// //                 /// SEARCH BAR
// //                 GestureDetector(
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(
// //                         builder: (_) => const CountrySearchScreen(),
// //                       ),
// //                     );
// //                   },
// //                   child: Container(
// //                     height: 52,
// //                     padding: const EdgeInsets.symmetric(horizontal: 16),
// //                     decoration: BoxDecoration(
// //                       color: Colors.white.withOpacity(0.08),
// //                       borderRadius: BorderRadius.circular(30),
// //                       border: Border.all(color: Colors.white24),
// //                     ),
// //                     child: const Row(
// //                       children: [
// //                         Icon(Icons.search, color: Colors.white70),
// //                         SizedBox(width: 10),
// //                         Text(
// //                           "Search country...",
// //                           style: TextStyle(color: Colors.white70),
// //                         ),
// //                         Spacer(),
// //                         Icon(Icons.tune, color: Colors.white70),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 30),
// //
// //                 const SizedBox(height: 30),
// //
// //                 /// 🔹 QUICK ACTIONS (CENTER SECTION)
// //                 Padding(
// //                   padding: const EdgeInsets.symmetric(horizontal: 20),
// //                   child: Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       _quickItem(Icons.public, "Countries"),
// //                       _quickItem(Icons.currency_exchange, "Currency"),
// //                       _quickItem(Icons.language, "Language"),
// //                       _quickItem(Icons.flight, "Travel"),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 /// 🌍 GLOBE (PREMIUM LOOK)
// //                 Center(
// //                   child: Container(
// //                     height: 230,
// //                     width: 230,
// //                     decoration: BoxDecoration(
// //                       shape: BoxShape.circle,
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.blueAccent.withOpacity(0.2),
// //                           blurRadius: 80,
// //                           spreadRadius: 25,
// //                         ),
// //                         BoxShadow(
// //                           color: Colors.lightBlue.withOpacity(0.1),
// //                           blurRadius: 120,
// //                           spreadRadius: 40,
// //                         ),
// //                       ],
// //                       image: const DecorationImage(
// //                         image: NetworkImage(
// //                           "https://cdn.pixabay.com/photo/2011/12/14/12/11/earth-11015_1280.jpg",
// //                         ),
// //                         fit: BoxFit.cover,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const Spacer(),
// //
// //                 /// 🔻 BOTTOM NAV BAR
// //                 ClipRRect(
// //                   borderRadius: BorderRadius.circular(30),
// //                   child: BackdropFilter(
// //                     filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
// //                     child: Container(
// //                       height: 65,
// //                       decoration: BoxDecoration(
// //                         color: Colors.white.withOpacity(0.08),
// //                         borderRadius: BorderRadius.circular(30),
// //                         border: Border.all(color: Colors.white24),
// //                       ),
// //                       child: Row(
// //                         mainAxisAlignment: MainAxisAlignment.spaceAround,
// //                         children: [
// //                           IconButton(
// //                             onPressed: () {
// //                               setState(() => selectedIndex = 0);
// //                             },
// //                             icon: Icon(Icons.home,
// //                                 color: selectedIndex == 0 ? Colors.blueAccent : Colors.white70),
// //                           ),
// //                           IconButton(
// //                             onPressed: () {
// //                               setState(() => selectedIndex = 1);
// //                             },
// //                             icon: Icon(Icons.search,
// //                                 color: selectedIndex == 1 ? Colors.blueAccent : Colors.white70),
// //                           ),
// //                           IconButton(
// //                             onPressed: () {
// //                               setState(() => selectedIndex = 2);
// //                             },
// //                             icon: Icon(Icons.favorite_border,
// //                                 color: selectedIndex == 2 ? Colors.blueAccent : Colors.white70),
// //                           ),
// //                           IconButton(
// //                             onPressed: () {
// //                               setState(() => selectedIndex = 3);
// //                             },
// //                             icon: Icon(Icons.person_outline,
// //                                 color: selectedIndex == 3 ? Colors.blueAccent : Colors.white70),
// //                           ),
// //                         ],
// //                       )
// //                     ),
// //                   ),
// //                 ),
// //
// //                 /// MINIMAL BOTTOM SPACE (LIKE DESIGN)
// //                 //const SizedBox(height: 40),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _quickItem(IconData icon, String label) {
// //     return Column(
// //       children: [
// //         Container(
// //           height: 50,
// //           width: 50,
// //           decoration: BoxDecoration(
// //             shape: BoxShape.circle,
// //             color: Colors.white.withOpacity(0.08),
// //             border: Border.all(color: Colors.white24),
// //           ),
// //           child: Icon(icon, color: Colors.white),
// //         ),
// //         const SizedBox(height: 6),
// //         Text(
// //           label,
// //           style: const TextStyle(color: Colors.white70, fontSize: 11),
// //         ),
// //       ],
// //     );
// //   }
// //
// //   List<Widget> _buildFlags() {
// //     final flags = [
// //       "https://flagcdn.com/w40/in.png",
// //       "https://flagcdn.com/w40/us.png",
// //       "https://flagcdn.com/w40/jp.png",
// //       "https://flagcdn.com/w40/au.png",
// //       "https://flagcdn.com/w40/br.png",
// //       "https://flagcdn.com/w40/de.png",
// //     ];
// //
// //     final radius = 120.0;
// //     final center = 150.0;
// //
// //     return List.generate(flags.length, (index) {
// //       final angle = (index / flags.length) * 2 * 3.1416;
// //
// //       final x = center + radius * cos(angle) - 20;
// //       final y = center + radius * sin(angle) - 20;
// //
// //       return Positioned(
// //         left: x,
// //         top: y,
// //         child: Container(
// //           padding: const EdgeInsets.all(4),
// //           decoration: BoxDecoration(
// //             color: Colors.white.withOpacity(0.08),
// //             borderRadius: BorderRadius.circular(10),
// //             border: Border.all(color: Colors.white24),
// //           ),
// //           child: Image.network(
// //             flags[index],
// //             height: 28,
// //           ),
// //         ),
// //       );
// //     });
// //   }
// // }
//
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../country/country_search_screen.dart';
// import '../profile/profile_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   int selectedIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//
//           /// 🌌 BACKGROUND
//           Positioned.fill(
//             child: Image.network(
//               "https://images.unsplash.com/photo-1462331940025-496dfbfc7564",
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           Positioned.fill(
//             child: Container(color: Colors.black.withOpacity(0.40)),
//           ),
//
//           /// 🔵 TOP GLOW
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               height: 260,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.blueAccent.withOpacity(0.3),
//                     Colors.transparent,
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//             ),
//           ),
//
//           /// 🌟 CENTER GLOW
//           Positioned.fill(
//             child: Center(
//               child: Container(
//                 width: 300,
//                 height: 300,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       Colors.blue.withOpacity(0.1),
//                       Colors.transparent,
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           /// 📱 CONTENT SWITCH
//           SafeArea(
//             child: _getPage(),
//           ),
//
//           /// 🔻 BOTTOM BAR (FIXED)
//           Positioned(
//             left: 16,
//             right: 16,
//             bottom: 16,
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(30),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                 child: Container(
//                   height: 65,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.08),
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(color: Colors.white24),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _navItem(Icons.home, 0),
//                       _navItem(Icons.search, 1),
//                       _navItem(Icons.favorite_border, 2),
//                       _navItem(Icons.person_outline, 3),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// 🔥 PAGE SWITCH LOGIC
//   Widget _getPage() {
//     switch (selectedIndex) {
//       case 0:
//         return _homeUI();
//       case 1:
//         return const CountrySearchScreen();
//       case 2:
//         return const Center(
//           child: Text("Favorites", style: TextStyle(color: Colors.white)),
//         );
//       case 3:
//         return const ProfileScreen(
//           name: "Jigna",
//           email: "jigna@email.com",
//           image: "https://i.pravatar.cc/300",
//         );
//       default:
//         return _homeUI();
//     }
//   }
//
//   /// 🏠 HOME UI
//   Widget _homeUI() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         /// HEADER
//         Padding(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: const [
//               Icon(Icons.menu, color: Colors.white),
//               Icon(Icons.notifications_none, color: Colors.white),
//             ],
//           ),
//         ),
//
//         /// TITLE
//         const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             "Global Country",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 26,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//
//         const SizedBox(height: 20),
//
//         /// SEARCH BAR
//         GestureDetector(
//           onTap: () {
//             setState(() => selectedIndex = 1);
//           },
//           child: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 16),
//             height: 52,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.08),
//               borderRadius: BorderRadius.circular(30),
//               border: Border.all(color: Colors.white24),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.search, color: Colors.white70),
//                 SizedBox(width: 10),
//                 Text("Search country...", style: TextStyle(color: Colors.white70)),
//                 Spacer(),
//                 Icon(Icons.tune, color: Colors.white70),
//               ],
//             ),
//           ),
//         ),
//
//         const SizedBox(height: 30),
//
//         /// QUICK ACTIONS
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _quickItem(Icons.public, "Countries"),
//               _quickItem(Icons.currency_exchange, "Currency"),
//               _quickItem(Icons.language, "Language"),
//               _quickItem(Icons.flight, "Travel"),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 40),
//
//         /// GLOBE
//         Center(
//           child: Container(
//             height: 230,
//             width: 230,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.blueAccent.withOpacity(0.2),
//                   blurRadius: 80,
//                   spreadRadius: 25,
//                 ),
//               ],
//               image: const DecorationImage(
//                 image: NetworkImage(
//                   "https://cdn.pixabay.com/photo/2011/12/14/12/11/earth-11015_1280.jpg",
//                 ),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// 🔘 NAV ITEM
//   Widget _navItem(IconData icon, int index) {
//     return IconButton(
//       onPressed: () {
//         setState(() => selectedIndex = index);
//       },
//       icon: Icon(
//         icon,
//         color: selectedIndex == index
//             ? Colors.blueAccent
//             : Colors.white70,
//       ),
//     );
//   }
//
//   /// 🔹 QUICK ITEM
//   Widget _quickItem(IconData icon, String label) {
//     return Column(
//       children: [
//         Container(
//           height: 50,
//           width: 50,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: Colors.white.withOpacity(0.08),
//             border: Border.all(color: Colors.white24),
//           ),
//           child: Icon(icon, color: Colors.white),
//         ),
//         const SizedBox(height: 6),
//         Text(
//           label,
//           style: const TextStyle(color: Colors.white70, fontSize: 11),
//         ),
//       ],
//     );
//   }
// }