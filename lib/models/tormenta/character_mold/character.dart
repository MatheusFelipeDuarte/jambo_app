import 'package:jambo_app/models/tormenta/character_mold/divinity.dart';
import 'package:jambo_app/models/tormenta/character_mold/expertise.dart';
import 'package:jambo_app/models/tormenta/character_mold/origin.dart';
import 'package:jambo_app/models/tormenta/creature.dart';
import 'package:jambo_app/models/tormenta/character_mold/race.dart';
import 'package:jambo_app/models/tormenta/character_mold/rpg_class.dart';
import 'package:jambo_app/models/tormenta/armor.dart';
import 'package:jambo_app/models/tormenta/proficiencies.dart';
import 'package:jambo_app/models/tormenta/skills.dart';
import 'package:jambo_app/models/tormenta/spells.dart';
import 'package:jambo_app/models/tormenta/equipment.dart';
import 'package:jambo_app/models/tormenta/immunities.dart';

class Character extends Creature {
  String user;
  String? past;
  int level;
  RaceName race;
  OriginName? origin;
  ClassesName className;
  DivinityName divinity;
  Armor armor;
  List<Proficiencies> proficiencies;
  List<Skills> skills;
  List<Spells>? spells;
  List<ExpertiseName> expertiseSets;
  List<Equipment> equipment;
  int tibar;
  int reductionDamage;
  List<Immunities> immunities;
  String? notes;

  Character({
    required String name,
    required this.user,
    this.past,
    required this.level,
    required this.race,
    this.origin,
    required this.className,
    required this.divinity,
    required this.armor,
    required this.proficiencies,
    required this.skills,
    this.spells,
    required this.expertiseSets,
    required this.equipment,
    required this.tibar,
    required this.reductionDamage,
    required this.immunities,
    this.notes,
  }) : super(name: name);

  @override
  String toString() {
    return 'Character(name: $name, user: $user, level: $level, race: $race, origin: $origin, class: $rpgClass, divinity: $divinity, armor: $armor, proficiencies: $proficiencies, skills: $skills, spells: $spells, expertiseSets: $expertiseSets, equipment: $equipment, tibar: $tibar, reductionDamage: $reductionDamage, immunities: $immunities, notes: $notes)';
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'user': user,
      'past': past,
      'level': level,
      'race': race.map((r) => r.toJson()).toList(),
      'origin': origin?.toJson(),
      'class': className.map((c) => c.toJson()).toList(),
      'divinity': divinity.toJson(),
      'armor': armor.toJson(),
      'proficiencies': proficiencies.map((p) => p.toString()).toList(),
      'skills': skills.map((s) => s.toJson()).toList(),
      'spells': spells?.map((sp) => sp.toJson()).toList(),
      'expertiseSets': expertiseSets.map((e) => e.toJson()).toList(),
      'equipment': equipment.map((eq) => eq.toJson()).toList(),
      'tibar': tibar,
      'reductionDamage': reductionDamage,
      'immunities': immunities.map((i) => i.toJson()).toList(),
      'notes': notes,
    };
  }
}