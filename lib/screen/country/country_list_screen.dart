import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';

class CountryListScreen extends StatelessWidget {
  const CountryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Countries")),
      body: ListView.builder(
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final c = countries[index];

          return ListTile(
            leading: Image.network(c['flag']!),
            title: Text(c['name']!),
            subtitle: Text(c['capital']!),
          );
        },
      ),
    );
  }
}