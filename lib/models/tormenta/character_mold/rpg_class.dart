import 'package:jambo_app/models/tormenta/character_mold/expertise.dart';

class RpgClass {
  final ClassesName name;
  final String description;
  final int initialHealthPoints;
  final int healthPointsPerLevel;
  final int manaPointsPerLevel;
  final List<ExpertiseName> fixedExpertise;
  final List<ExpertiseName> selectableExpertise;
  final List<Proficiences> proficiences;
  final List<ClassSkills> classSkills;
  final List<ClassPower> classPowers;
  final bool magicClass;

  RpgClass({
    required this.name,
    required this.description,
    required this.initialHealthPoints,
    required this.healthPointsPerLevel,
    required this.manaPointsPerLevel,
    required this.fixedExpertise,
    required this.selectableExpertise,
    required this.proficiences,
    required this.classSkills,
    required this.classPowers,
    required this.magicClass,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'initialHealthPoints': initialHealthPoints,
      'healthPointsPerLevel': healthPointsPerLevel,
      'manaPointsPerLevel': manaPointsPerLevel,
      'fixedExpertise': fixedExpertise.map((e) => e.toJson()).toList(),
      'selectableExpertise': selectableExpertise.map((e) => e.toJson()).toList(),
      'proficiences': proficiences.map((e) => e.toString()).toList(),
      'classSkills': classSkills.map((e) => e.toJson()).toList(),
      'classPowers': classPowers.map((e) => e.toJson()).toList(),
      'magicClass': magicClass,
    };
  }

  @override
  String toString() {
    return 'RpgClass(name: $name, description: $description, initialHealthPoints: $initialHealthPoints, healthPointsPerLevel: $healthPointsPerLevel, manaPointsPerLevel: $manaPointsPerLevel, fixedExpertise: $fixedExpertise, selectableExpertise: $selectableExpertise, proficiences: $proficiences, classSkills: $classSkills, classPowers: $classPowers, magicClass: $magicClass)';
  }
}


enum ClassesName {
  arcanist('Arcanista'),
  barbarian('Bárbaro'),
  bard('Bardo'),
  buccaneer('Bucaneiro'),
  hunter('Caçador'),
  knight('Cavaleiro'),
  cleric('Clérigo'),
  druid('Druida'),
  warrior('Guerreiro'),
  artifice('Inventor'),
  rogue('Ladino'),
  fighter('Lutador'),
  noble('Nobre'),
  paladin('Paladino');

  final String translated;
  const ClassesName(this.translated);
}