import 'package:flutter/material.dart';
import '../../service/language_service.dart';
import '../../widgets/app_background.dart';
import 'language_countries_screen.dart';

class LanguageSearchScreen extends StatefulWidget {
  const LanguageSearchScreen({super.key});

  @override
  State<LanguageSearchScreen> createState() =>
      _LanguageSearchScreenState();
}

class _LanguageSearchScreenState
    extends State<LanguageSearchScreen> {
  final TextEditingController controller =
  TextEditingController();

  List languages = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchLanguages("");
  }

  Future<void> fetchLanguages(String search) async {
    setState(() => loading = true);

    final result =
    await LanguageService.getLanguages(search);

    setState(() {
      languages = result;
      loading = false;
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
                  controller: controller,
                  style:
                  const TextStyle(color: Colors.white),
                  onChanged: fetchLanguages,
                  decoration: InputDecoration(
                    hintText: "Search language...",
                    hintStyle: const TextStyle(
                        color: Colors.white54),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Colors.white,
                    ),
                    filled: true,
                    fillColor: Colors.white10,
                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              if (loading)
                const Expanded(
                  child: Center(
                    child:
                    CircularProgressIndicator(),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: languages.length,
                    itemBuilder: (context, index) {
                      final lang =
                      languages[index];

                      return Card(
                        color: Colors.white10,
                        margin:
                        const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => LanguageCountriesScreen(
                                  code: lang["code"],
                                  name: lang["name"],
                                ),
                              ),
                            );
                          },
                          leading: const Icon(
                            Icons.language,
                            color: Colors.blue,
                          ),
                          title: Text(
                            lang["name"],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            "Code: ${lang["code"]}",
                            style:
                            const TextStyle(
                              color:
                              Colors.white70,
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
      ),
    );
  }
}