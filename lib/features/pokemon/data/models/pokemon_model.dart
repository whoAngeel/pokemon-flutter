import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';

class PokemonModel extends Pokemon {
  PokemonModel({required super.name, required super.image, required super.id});

  factory PokemonModel.fromJson(json) {
    return PokemonModel(
      name: json['name'],
      image: json['sprites']["front_defaults"],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'id': id,
      'sprites': {'front_default': image},
    };
  }

  factory PokemonModel.fromEntity(Pokemon pokemon) {
    return PokemonModel(
      name: pokemon.name,
      image: pokemon.image,
      id: pokemon.id,
    );
  }
}
