import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:conf_app_bad_structure_example/agenda_item.dart';
import 'package:conf_app_bad_structure_example/app_drawer.dart';

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  List<AgendaItem> _agendaItems = [];

  @override
  void initState() {
    super.initState();
    _loadAgenda();
  }

  Future<void> _loadAgenda() async {
    final String jsonString = await rootBundle.loadString('assets/agenda.json');
    final List<dynamic> jsonResponse = json.decode(jsonString);
    setState(() {
      _agendaItems = jsonResponse.map((json) => AgendaItem.fromJson(json)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
        backgroundColor: const Color(0xFF14336c),
      ),
      drawer: const AppDrawer(),
      backgroundColor: const Color(0xFF14336c),
      body: ListView.builder(
        itemCount: _agendaItems.length,
        itemBuilder: (context, index) {
          final item = _agendaItems[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 16),
                      const SizedBox(width: 4),
                      Text(item.time),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(item.description),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8.0,
                    children: item.tags
                        .map((tag) => Chip(
                              label: Text(tag, style: const TextStyle(color: Colors.white)),
                              backgroundColor: const Color(0xFF14336c),
                              shape: const StadiumBorder(),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
