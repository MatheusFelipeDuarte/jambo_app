import 'package:jambo_app/models/tormenta/attributes.dart';
import 'package:jambo_app/models/tormenta/character_mold/race.dart';

/// Registro imutável de raças baseado no enum RaceName.
/// Evita criação de raças fora do conjunto "canônico" do livro.
class Races {
  static final Map<RaceName, Race> _byName = {
    RaceName.human: Race(
      name: RaceName.human,
      description: 'Versáteis e adaptáveis.',
      raceSkills: const [
        RaceSkill(
          name: 'Versatilidade Humana',
          description: 'Habilidade racial genérica (preencha conforme o livro).',
          effect: [],
          activatable: false,
        ),
      ],
      attributeModifications: Attributes(
        strength: 0,
        dexterity: 0,
        constitution: 0,
        intelligence: 0,
        wisdom: 0,
        charisma: 0,
      ),
    ),
    RaceName.dwarf: Race(
      name: RaceName.dwarf,
      description: 'Robustos e resilientes.',
      raceSkills: const [
        RaceSkill(
          name: 'Tradição Anã',
          description: 'Habilidade racial genérica (preencha conforme o livro).',
          effect: [],
          activatable: false,
        ),
      ],
      attributeModifications: Attributes(
        strength: 0,
        dexterity: 0,
        constitution: 0,
        intelligence: 0,
        wisdom: 0,
        charisma: 0,
      ),
    ),
    RaceName.elf: Race(
      name: RaceName.elf,
      description: 'Graciosos e atentos.',
      raceSkills: const [
        RaceSkill(
          name: 'Graça Élfica',
          description: 'Habilidade racial genérica (preencha conforme o livro).',
          effect: [],
          activatable: false,
        ),
      ],
      attributeModifications: Attributes(
        strength: 0,
        dexterity: 0,
        constitution: 0,
        intelligence: 0,
        wisdom: 0,
        charisma: 0,
      ),
    ),
    // TODO: Completar com as descrições e habilidades segundo o livro
  };

  static Race of(RaceName name) {
    final race = _byName[name];
    if (race == null) {
      throw ArgumentError('Raça não registrada: $name');
    }
    return race;
  }

  static List<Race> get all => List.unmodifiable(_byName.values);
}
