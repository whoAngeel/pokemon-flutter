import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/data/datasource/pokemon_local_datasource.dart';
import 'package:flutter_tutorial/features/pokemon/data/datasource/pokemon_remote_datasource.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonLocalDataSource localDataSource;
  final PokemonRemoteDataSource remoteDataSource;

  PokemonRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, bool>> capturePokemon(Pokemon pokemon) async {
    try {
      final bool result = await localDataSource.capturePokemon(pokemon);
      return Right(result);
    } on LocalFailure {
      return Left(LocalFailure());
    }
  }

  @override
  Future<Either<Failure, List<Pokemon>>> getCapturedPokemons() async {
    try {
      final List<Pokemon> result = await localDataSource.getCapturedPokemons();
      return Right(result);
    } on LocalFailure {
      return Left(LocalFailure());
    }
  }

  @override
  Future<Either<Failure, Pokemon>> getPokemon(int id) async {
    try {
      final Pokemon result = await remoteDataSource.getPokemon(id);
      return Right(result);
    } on DioException {
      return Left(ServerFailure());
    }
  }
}
