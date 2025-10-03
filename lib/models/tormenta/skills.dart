import 'package:jambo_app/models/tormenta/effect.dart';

/// Base para habilidades/perícias com efeito e possibilidade de ativação.
class Skills {
  final String name;
  final String description;
  final List<Effect> effect;
  final bool activatable;

  const Skills({
    required this.name,
    required this.description,
    this.effect = const [],
    this.activatable = false,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'effect': effect.map((e) => {
              'name': e.name,
              'description': e.description,
            }).toList(),
        'activatable': activatable,
      };

  @override
  String toString() => 'Skills(name: $name, activatable: $activatable)';
}