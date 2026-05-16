import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../widgets/app_background.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() =>
      _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState
    extends State<CurrencyConverterScreen> {
  final TextEditingController amountController =
  TextEditingController();

  List<String> currencies = [];

  String fromCurrency = "INR";
  String toCurrency = "USD";

  double result = 0;
  bool isLoading = false;

  static const String baseUrl =
      "http://148.113.213.115/countryapi";

  @override
  void initState() {
    super.initState();
    fetchCurrencies();
  }

  Future<void> fetchCurrencies() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/currencies?search=&limit=200"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> currencyData =
        data["currencies"];

        setState(() {
          currencies = currencyData
              .map((e) => e["code"].toString())
              .toList();

          if (currencies.isNotEmpty) {
            fromCurrency = currencies.first;
            toCurrency = currencies.length > 1
                ? currencies[1]
                : currencies.first;
          }
        });
      }
    } catch (e) {
      debugPrint("Currency Fetch Error: $e");
    }
  }

  Future<void> convertCurrency() async {
    if (amountController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter amount"),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    final amount =
        double.tryParse(amountController.text) ?? 0;

    try {
      final response = await http.get(
        Uri.parse(
          "$baseUrl/currencies/convert?from=$fromCurrency&to=$toCurrency&amount=$amount",
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          result =
              double.parse(data["result"].toString());
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      debugPrint("Convert error: $e");
      setState(() => isLoading = false);
    }
  }

  void swapCurrencies() {
    setState(() {
      final temp = fromCurrency;
      fromCurrency = toCurrency;
      toCurrency = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.45),
              ),
            ),
            SafeArea(
              child: currencies.isEmpty
                  ? const Center(
                child:
                CircularProgressIndicator(),
              )
                  : Padding(
                padding:
                const EdgeInsets.all(20),
                child: Column(
                  children: [
                    /// TOP HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () =>
                              Navigator.pop(
                                  context),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                        const Text(
                          "Currency Converter",
                          style: TextStyle(
                            color:
                            Colors.white,
                            fontSize: 22,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ],
                    ),

                    // const SizedBox(
                    //     height: 15),

                    /// CENTER CARD
                    Expanded(
                      child: Center(
                        child:
                        SingleChildScrollView(
                          child:
                          ConstrainedBox(
                            constraints:
                            const BoxConstraints(
                              maxWidth: 500,
                            ),
                            child:
                            ClipRRect(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  25),
                              child:
                              BackdropFilter(
                                filter:
                                ImageFilter
                                    .blur(
                                  sigmaX: 10,
                                  sigmaY: 10,
                                ),
                                child:
                                Container(
                                  padding:
                                  const EdgeInsets
                                      .all(
                                      20),
                                  decoration:
                                  BoxDecoration(
                                    color: Colors
                                        .white
                                        .withOpacity(
                                        0.08),
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                        25),
                                  ),
                                  child:
                                  Column(
                                    children: [
                                      TextField(
                                        controller:
                                        amountController,
                                        keyboardType:
                                        const TextInputType.numberWithOptions(
                                            decimal:
                                            true),
                                        style:
                                        const TextStyle(
                                          color: Colors
                                              .white,
                                        ),
                                        decoration:
                                        InputDecoration(
                                          hintText:
                                          "Enter Amount",
                                          hintStyle:
                                          const TextStyle(
                                            color: Colors
                                                .white54,
                                          ),
                                          filled:
                                          true,
                                          fillColor: Colors
                                              .white
                                              .withOpacity(
                                              0.05),
                                          border:
                                          OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(
                                                16),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(
                                          height:
                                          25),

                                      Row(
                                        children: [
                                          Expanded(
                                            child:
                                            _currencyDropdown(
                                              fromCurrency,
                                                  (val) => setState(() =>
                                              fromCurrency =
                                              val!),
                                            ),
                                          ),

                                          GestureDetector(
                                            onTap:
                                            swapCurrencies,
                                            child:
                                            const Padding(
                                              padding:
                                              EdgeInsets.symmetric(
                                                  horizontal:
                                                  12),
                                              child:
                                              Icon(
                                                Icons
                                                    .swap_horiz,
                                                color:
                                                Colors.white,
                                                size:
                                                30,
                                              ),
                                            ),
                                          ),

                                          Expanded(
                                            child:
                                            _currencyDropdown(
                                              toCurrency,
                                                  (val) => setState(() =>
                                              toCurrency =
                                              val!),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(
                                          height:
                                          30),

                                      GestureDetector(
                                        onTap:
                                        convertCurrency,
                                        child:
                                        Container(
                                          width: double
                                              .infinity,
                                          height:
                                          55,
                                          decoration:
                                          BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(
                                                18),
                                            gradient:
                                            const LinearGradient(
                                              colors: [
                                                Colors.blueAccent,
                                                Colors.lightBlue,
                                              ],
                                            ),
                                          ),
                                          child:
                                          Center(
                                            child: isLoading
                                                ? const CircularProgressIndicator(
                                              color:
                                              Colors.white,
                                            )
                                                : const Text(
                                              "Convert",
                                              style:
                                              TextStyle(
                                                color:
                                                Colors.white,
                                                fontSize:
                                                18,
                                                fontWeight:
                                                FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(
                                          height:
                                          40),

                                      Text(
                                        "${result.toStringAsFixed(2)} $toCurrency",
                                        style:
                                        const TextStyle(
                                          color: Colors
                                              .white,
                                          fontSize:
                                          30,
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _currencyDropdown(
      String value,
      Function(String?) onChanged,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
          horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: DropdownButton<String>(
        value: value,
        dropdownColor: Colors.black87,
        isExpanded: true,
        underline: const SizedBox(),
        style: const TextStyle(
          color: Colors.white,
        ),
        items: currencies
            .map(
              (e) => DropdownMenuItem(
            value: e,
            child: Text(e),
          ),
        )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}