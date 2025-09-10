import 'package:get_it/get_it.dart';
import 'package:flutter_tutorial/features/pokemon/data/datasource/pokemon_local_datasource.dart';
import 'package:flutter_tutorial/features/pokemon/data/datasource/pokemon_remote_datasource.dart';
import 'package:flutter_tutorial/features/pokemon/data/repositories/pokemon_repository_impl.dart';
import 'package:flutter_tutorial/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:flutter_tutorial/features/pokemon/domain/use_cases/capture_pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/domain/use_cases/get_captured_pokemons.dart';
import 'package:flutter_tutorial/features/pokemon/domain/use_cases/search_pokemon.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Data sources
  getIt.registerLazySingleton<PokemonLocalDataSource>(
    () => HivePokemonLocalDataSourceImpl(), // Usar la implementación concreta
  );

  getIt.registerLazySingleton<PokemonRemoteDataSource>(
    () => PokemonRemoteDataSourceImpl(),
  );

  // Repository
  getIt.registerLazySingleton<PokemonRepository>(
    () => PokemonRepositoryImpl(
      localDataSource: getIt(),
      remoteDataSource: getIt(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton<CapturePokemonUseCase>(
    () => CapturePokemonUseCase(repository: getIt()),
  );

  getIt.registerLazySingleton<GetCapturedPokemonsUseCase>(
    () => GetCapturedPokemonsUseCase(repository: getIt()),
  );

  getIt.registerLazySingleton<GetPokemonUseCase>(
    () => GetPokemonUseCase(repository: getIt()),
  );
}
