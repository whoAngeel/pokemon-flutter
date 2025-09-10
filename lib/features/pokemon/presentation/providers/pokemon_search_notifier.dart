import 'package:flutter_tutorial/core/errors/failure.dart';
import 'package:flutter_tutorial/features/pokemon/domain/entities/pokemon.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/providers/pokemon_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_search_notifier.g.dart';

class PokemonSearchState {
  final Pokemon? pokemon;
  final bool isLoading;
  final String? error;
  final int? currentId;

  const PokemonSearchState({
    this.pokemon,
    this.isLoading = false,
    this.error,
    this.currentId,
  });

  PokemonSearchState copyWith({
    Pokemon? pokemon,
    bool? isLoading,
    String? error,
    int? currentId,
  }) {
    return PokemonSearchState(
      pokemon: pokemon ?? this.pokemon,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      currentId: currentId ?? this.currentId,
    );
  }
}

@riverpod
class PokemonSearchNotifier extends _$PokemonSearchNotifier {
  @override
  PokemonSearchState build() {
    return const PokemonSearchState();
  }

  // Guardar pokemon por ID
  Future<void> searchPokemon(int id) async {
    state = state.copyWith(isLoading: true, error: null, currentId: id);
    final getPokemonUseCase = ref.read(getPokemonUseCaseProvider);
    final result = await getPokemonUseCase(id);

    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: _getErrorMessage(failure),
      ),
      (pokemon) => state = state.copyWith(isLoading: false, pokemon: pokemon),
    );
  }

  // limpiar el estado
  void clearSearch() {
    state = const PokemonSearchState();
  }

  String _getErrorMessage(Failure failure) {
    if (failure is LocalFailure) {
      return 'Error al acceder al almacenamiento local';
    }
    return 'Ha ocurrido un error inesperado';
  }
}
