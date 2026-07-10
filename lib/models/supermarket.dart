class Supermarket {
  final String id;
  final String name;
  final String location;

  Supermarket({
    required this.id,
    required this.name,
    required this.location,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
    };
  }

  factory Supermarket.fromMap(Map<String, dynamic> map) {
    return Supermarket(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      location: map['location'] ?? '',
    );
  }
}
