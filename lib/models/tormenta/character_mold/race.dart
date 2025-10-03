import 'package:jambo_app/models/tormenta/attributes.dart';
import 'package:jambo_app/models/tormenta/skills.dart';

class Race {
  final RaceName name;
  final String description;
  final List<RaceSkill> raceSkills;
  // Modificadores de atributos fixos por raça (um conjunto por raça)
  final Attributes attributeModifications;

  Race({
    required this.name,
    required this.description,
    required this.raceSkills,
    required this.attributeModifications,
  });
}


class RaceSkill extends Skills {
  const RaceSkill({
    required super.name,
    required super.description,
    required super.effect,
    required super.activatable,
  });
}


enum RaceName {
  // Core races - Livro do Jogador
  human("Humano"),
  dwarf("Anão"),
  dahllan("Dahllan"),
  elf("Elfo"),
  goblin("Goblin"),
  lefou("Lefou"),
  minotaur("Minotauro"),
  qareen("Qareen"),
  golem("Golem"),
  hynne("Hynne"),
  kliren("Kliren"),
  medusa("Medusa"),
  osteon("Osteon"),
  merfolk("Sereia/Tritão"),
  sylph("Sílfide"),
  suraggel("Suraggel"),
  trog("Trog"),

  // Expanded races - Ameças de arton
  bugbear("Bugbear"),
  centaur("Centauro"),
  ceratops("Ceratops"),
  seaElf("Elfo-do-mar"),
  finntroll("Finntroll"),
  gnoll("Gnoll"),
  golemExtra("Golem"),
  harpy("Harpia"),
  hobgoblin("Hobgoblin"),
  kallyanach("Kallyanach"),
  kaijin("Kaijin"),
  kappa("Kappa"),
  kobold("Kobold"),
  mashin("Mashin"),
  halfOrc("Meio-orc"),
  minauro("Minauro"),
  moreau("Moreau"),
  nagah("Nagah"),
  nezumi("Nezumi"),
  ogre("Ogro"),
  orc("Orc"),
  pteros("Pteros"),
  soterrado("Soterrado"),
  tabrachi("Tabrachi"),
  tengu("Tengu"),
  dwarfTrog("Trog anão"),
  velocis("Velocis"),
  voracis("Voracis"),
  yidishan("Yidishan"),

  // Expanded races - Heróis de arton
  faerie("Duende"),
  eiradaan("Eiradaan"),
  galokk("Galokk"),
  halfElf("Meio-Elfo"),
  satyr("Sátiro");

  final String translation;
  const RaceName(this.translation);
}