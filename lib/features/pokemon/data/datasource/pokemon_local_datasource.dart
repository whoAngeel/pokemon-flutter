import 'package:flutter/material.dart';
import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/data/models/pokemon_model.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:hive_flutter/adapters.dart';

abstract class PokemonLocalDataSource {
  Future<bool> capturePokemon(Pokemon pokemon);
  Future<List<PokemonModel>> getCapturedPokemons();
}

class HivePokemonLocalDataSourceImpl implements PokemonLocalDataSource {
  HivePokemonLocalDataSourceImpl() {
    Hive.initFlutter();
  }
  @override
  Future<bool> capturePokemon(Pokemon pokemon) async {
    try {
      Box<dynamic> box = await Hive.openBox('pokemons');
      box.put(pokemon.id, PokemonModel.fromEntity(pokemon));
      return true;
    } catch (e) {
      debugPrint(e.toString());
      throw LocalFailure();
    }
  }

  @override
  Future<List<PokemonModel>> getCapturedPokemons() async {
    try {
      Box<dynamic> box = await Hive.openBox('pokemons');
      return box.values.map((p) => PokemonModel.fromJson(p)).toList();
    } catch (e) {
      debugPrint(e.toString());
      throw LocalFailure();
    }
  }
}
