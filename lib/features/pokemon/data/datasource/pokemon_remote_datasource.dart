import 'package:flutter_tutorial/features/pokemon/data/models/pokemon_model.dart';
import 'package:dio/dio.dart';

abstract class PokemonRemoteDataSource {
  Future<PokemonModel> getPokemon(int id);
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  final dio = Dio();
  @override
  Future<PokemonModel> getPokemon(int id) async {
    final response = await dio.get('https://pokeapi.co/api/v2/pokemon/$id/');
    return PokemonModel.fromJson(response.data);
  }
}
