class AgendaItem {
  final String time;
  final String place;
  final String theme;
  final List<String> tags;
  final String title;
  final String description;

  AgendaItem({
    required this.time,
    required this.place,
    required this.theme,
    required this.tags,
    required this.title,
    required this.description,
  });

  factory AgendaItem.fromJson(Map<String, dynamic> json) {
    return AgendaItem(
      time: json['time'],
      place: json['place'],
      theme: json['theme'],
      tags: List<String>.from(json['tags']),
      title: json['title'],
      description: json['description'],
    );
  }
}
