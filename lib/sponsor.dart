class Sponsor {
  final String name;
  final String image;

  Sponsor({required this.name, required this.image});

  factory Sponsor.fromJson(Map<String, dynamic> json) {
    return Sponsor(
      name: json['name'],
      image: json['image'],
    );
  }
}
