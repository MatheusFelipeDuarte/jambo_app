class Expertise {
  final ExpertiseName name;
  final String description;

  Expertise({
    required this.name,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }

  @override
  String toString() {
    return 'Expertise(name: $name, description: $description)';
  }
}

enum ExpertiseName {
  acrobatics("acrobacia"),
  dressage("adestramento"),
  athletics("atletismo"),
  acting("atuação"),
  ride("cavalgar"),
  knowledge("conhecimento"),
  cure("cura"),
  diplomacy("diplomacia"),
  deception("enganação"),
  fortitude("fortitude"),
  stealth("furtividade"),
  war("guerra"),
  initiative("iniciativa"),
  intimidation("intimidação"),
  intuition("intuição"),
  investigation("investigação"),
  gambling("jogatina"),
  thievery("ladinagem"),
  fight("luta"),
  mysticism("misticismo"),
  nobility("nobreza"),
  craftArmorer("ofício armeiro"),
  craftCraftsman("ofício artesão"),
  craftAlchemist("ofício alquimista"),
  craftChef("ofício chef"),
  craftTailor("ofício alfaiate"),
  craftOther1("outro ofício 1"),
  craftOther2("outro ofício 2"),
  craftOther3("outro ofício 3"),
  perception("percepção"),
  piloting("pilotagem"),
  aiming("pontaria"),
  reflex("reflexo"),
  religion("religião"),
  survival("sobrevivência"),
  will("vontade");

  final String displayName;

  const ExpertiseName(this.displayName);
}