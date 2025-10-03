import 'package:jambo_app/models/enums/creature_type.dart';
import 'package:jambo_app/models/tormenta/attributes.dart';
import 'package:jambo_app/models/mixins/points.dart';


class Attack {
  // Define attack fields here
}

class Creature with Points{
  final String name;
  final CreatureType creatureType;
  final String? description;
  final List<Attributes> attributes;
  final List<Attack>? attacks;
  final num defense;

  Creature({
    required this.name,
    required this.creatureType,
    this.description,
    required this.attributes,
    this.attacks,
    required this.defense,
  });
}