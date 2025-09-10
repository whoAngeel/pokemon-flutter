import 'package:dartz/dartz.dart';
import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/domain/repositories/pokemon_repository.dart';

class CapturePokemonUseCase {
  final PokemonRepository repository;

  CapturePokemonUseCase({required this.repository});

  Future<Either<Failure, bool>> call(Pokemon pokemon) {
    return repository.capturePokemon(pokemon);
  }
}
