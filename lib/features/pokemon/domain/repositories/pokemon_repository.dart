import 'package:dartz/dartz.dart';
import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';

abstract class PokemonRepository {
  Future<Either<Failure, Pokemon>> getPokemon(int id);
  Future<Either<Failure, bool>> capturePokemon(Pokemon pokemon);
  Future<Either<Failure, List<Pokemon>>> getCapturedPokemons();
}
