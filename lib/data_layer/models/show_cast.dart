import 'package:super_natural/data_layer/models/person.dart';

import 'character.dart';

class ShowCast {
  final Person person;
  final Character character;

  ShowCast({required this.person, required this.character});

  factory ShowCast.fromJson(Map<String, dynamic> json) {
    return ShowCast(
      person: Person.fromJson(json['person']),
      character: Character.fromJson(json['character']),
    );
  }
}