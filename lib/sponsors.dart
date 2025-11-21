import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:conf_app_bad_structure_example/sponsor.dart';
import 'package:conf_app_bad_structure_example/app_drawer.dart';

class SponsorsScreen extends StatefulWidget {
  const SponsorsScreen({super.key});

  @override
  State<SponsorsScreen> createState() => _SponsorsScreenState();
}

class _SponsorsScreenState extends State<SponsorsScreen> {
  List<Sponsor> _sponsors = [];

  @override
  void initState() {
    super.initState();
    _loadSponsors();
  }

  Future<void> _loadSponsors() async {
    final String jsonString = await rootBundle.loadString('assets/sponsors.json');
    final List<dynamic> jsonResponse = json.decode(jsonString);
    setState(() {
      _sponsors = jsonResponse.map((json) => Sponsor.fromJson(json)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sponsors'),
      ),
      drawer: const AppDrawer(),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: _sponsors.length,
        itemBuilder: (context, index) {
          final sponsor = _sponsors[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(sponsor.image),
            ),
          );
        },
      ),
    );
  }
}
