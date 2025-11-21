import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:conf_app_bad_structure_example/app_drawer.dart';

/// A class representing a speaker.
class Speaker {
  /// The URL of the speaker's avatar.
  final String avatar;
  /// The name of the speaker.
  final String name;
  /// The job title of the speaker.
  final String job;

  /// Creates a new [Speaker] instance.
  Speaker({required this.avatar, required this.name, required this.job});

  /// Creates a new [Speaker] instance from a JSON object.
  factory Speaker.fromJson(Map<String, dynamic> json) {
    return Speaker(
      avatar: json['avatar'],
      name: json['name'],
      job: json['job'],
    );
  }
}

/// A page that displays a list of speakers.
class SpeakersPage extends StatefulWidget {
  /// Creates a new [SpeakersPage] instance.
  const SpeakersPage({super.key});

  @override
  State<SpeakersPage> createState() => _SpeakersPageState();
}

class _SpeakersPageState extends State<SpeakersPage> {
  /// Fetches the list of speakers from the local JSON file.
  Future<List<Speaker>> _getSpeakers() async {
    final String response = await rootBundle.loadString('assets/speakers.json');
    final data = await json.decode(response) as List;
    return data.map((i) => Speaker.fromJson(i)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Speakers'),
        backgroundColor: const Color(0xFF14336c),
      ),
      drawer: const AppDrawer(),
      backgroundColor: const Color(0xFF14336c),
      body: FutureBuilder<List<Speaker>>(
        future: _getSpeakers(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
              ),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final speaker = snapshot.data![index];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.all(8.0),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(speaker.avatar),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          speaker.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF14336c),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          speaker.job,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
