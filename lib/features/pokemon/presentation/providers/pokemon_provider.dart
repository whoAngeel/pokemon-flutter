import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tutorial/features/pokemon/domain/use_cases/capture_pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/domain/use_cases/get_captured_pokemons.dart';
import 'package:flutter_tutorial/features/pokemon/domain/use_cases/search_pokemon.dart';
import 'package:get_it/get_it.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_provider.g.dart';

// provider para el caso de uso de capturar un pokemon
@riverpod
CapturePokemonUseCase capturePokemonUseCase(Ref ref) {
  return GetIt.instance<CapturePokemonUseCase>();
}

@riverpod
GetCapturedPokemonsUseCase getCapturedPokemonsUseCase(Ref ref) {
  return GetIt.instance<GetCapturedPokemonsUseCase>();
}

@riverpod
GetPokemonUseCase getPokemonUseCase(Ref ref) {
  return GetIt.instance<GetPokemonUseCase>();
}
