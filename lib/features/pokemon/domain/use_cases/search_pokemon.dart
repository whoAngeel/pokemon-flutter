import 'package:dartz/dartz.dart';
import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/domain/repositories/pokemon_repository.dart';

class GetPokemonUseCase {
  final PokemonRepository repository;

  GetPokemonUseCase({required this.repository});
  Future<Either<Failure, Pokemon>> call(int id) {
    return repository.getPokemon(id);
  }
}
