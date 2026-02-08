import 'package:super_natural/data_layer/models/image.dart';

class Character {
  final int id;
  final String name;
  final Image image;

  Character({required this.id, required this.name, required this.image});

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] ?? -1,
      name: json['name'] ?? 'No Name',
      image: Image.fromJson(json['image']),
    );
  }
}