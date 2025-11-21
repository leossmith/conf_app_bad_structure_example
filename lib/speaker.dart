class Speaker {
  final String name;
  final String job;
  final String avatar;

  Speaker({required this.name, required this.job, required this.avatar});

  factory Speaker.fromJson(Map<String, dynamic> json) {
    return Speaker(
      name: json['name'],
      job: json['job'],
      avatar: json['avatar'],
    );
  }
}
