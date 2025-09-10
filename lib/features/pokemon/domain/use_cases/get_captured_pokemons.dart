import 'package:dartz/dartz.dart';
import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/domain/repositories/pokemon_repository.dart';

class GetCapturedPokemonsUseCase {
  final PokemonRepository repository;

  GetCapturedPokemonsUseCase({required this.repository});

  Future<Either<Failure, List<Pokemon>>> call() {
    return repository.getCapturedPokemons();
  }
}
