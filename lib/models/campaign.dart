import 'package:jambo_app/models/user.dart';

class Campaign {
  final String id;
  final String name;
  final String description;
  final List<User> players;
  final User? dungeonMaster;  

  Campaign({
    required this.id,
    required this.name,
    required this.description,
    required this.players,
    this.dungeonMaster,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) {
    return Campaign(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      players: (json['players'] as List<dynamic>)
          .map((playerJson) => User.fromJson(playerJson as Map<String, dynamic>))
          .toList(),
      dungeonMaster: json['dungeonMaster'] != null
          ? User.fromJson(json['dungeonMaster'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'players': players.map((player) => player.toJson()).toList(),
      'dungeonMaster': dungeonMaster?.toJson(),
    };
  }
}
