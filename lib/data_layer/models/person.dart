import 'package:super_natural/data_layer/models/image.dart';

class Person {
  final int id;
  final String name;
  final String? birthday;
  final String? deathday;
  final String gender;
  final Image image;

  Person({
    required this.id,
    required this.name,
    this.birthday,
    this.deathday,
    this.gender = 'Not specified',
    required this.image,
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json['id'] ?? -1,
      name: json['name'] ?? 'Unknown Actor',
      birthday: json['birthday'] as String?,
      deathday: json['deathday'] as String?,
      gender: json['gender'] ?? 'Not specified',
      image: Image.fromJson(json['image']),
    );
  }
}