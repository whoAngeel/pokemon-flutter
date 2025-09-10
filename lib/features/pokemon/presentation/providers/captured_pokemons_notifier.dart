import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/providers/pokemon_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'captured_pokemons_notifier.g.dart';

class CapturedPokemonsState {
  final List<Pokemon> pokemons;
  final bool isLoading;
  final String? error;

  const CapturedPokemonsState({
    this.pokemons = const [],
    this.isLoading = false,
    this.error,
  });

  CapturedPokemonsState copyWith({
    List<Pokemon>? pokemons,
    bool? isLoading,
    String? error,
  }) {
    return CapturedPokemonsState(
      pokemons: pokemons ?? this.pokemons,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

@riverpod
class CapturedPokemonsNotifier extends _$CapturedPokemonsNotifier {
  @override
  CapturedPokemonsState build() {
    return const CapturedPokemonsState();
  }

  // cargar pokemon capturados
  Future<void> loadCapturePokemons() async {
    state = state.copyWith(isLoading: true, error: null);

    final getCapturedPokemonsUseCase = ref.read(
      getCapturedPokemonsUseCaseProvider,
    );
    final result = await getCapturedPokemonsUseCase();
    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: _getErrorMessage(failure),
      ),
      (pokemons) =>
          state = state.copyWith(isLoading: false, pokemons: pokemons),
    );
  }

  // capturar un pokemon
  Future<void> capturePokemon(Pokemon pokemon) async {
    final capturePokemonUseCase = ref.read(capturePokemonUseCaseProvider);
    final result = await capturePokemonUseCase(pokemon);

    result.fold(
      (failure) => state = state.copyWith(error: _getErrorMessage(failure)),
      (success) {
        if (success) {
          loadCapturePokemons();
        }
      },
    );
  }

  String _getErrorMessage(Failure failure) {
    if (failure is LocalFailure) {
      return 'Error al acceder al almacenamiento local';
    }
    return 'Ha ocurrido un error inesperado';
  }
}
