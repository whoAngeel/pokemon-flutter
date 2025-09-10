import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/providers/captured_pokemons_notifier.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/providers/pokemon_search_notifier.dart';

class PokemonSearchWidget extends ConsumerStatefulWidget {
  const PokemonSearchWidget({super.key});

  @override
  ConsumerState<PokemonSearchWidget> createState() =>
      _PokemonSearchWidgetState();
}

class _PokemonSearchWidgetState extends ConsumerState<PokemonSearchWidget> {
  final TextEditingController _idController = TextEditingController();

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(pokemonSearchNotifierProvider);
    final searchNotifier = ref.read(pokemonSearchNotifierProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _idController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'ID del Pokémon',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: searchState.isLoading
                    ? null
                    : () {
                        final id = int.tryParse(_idController.text);
                        if (id != null) {
                          searchNotifier.searchPokemon(id);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Por favor ingresa un id válido'),
                            ),
                          );
                        }
                      },
                child: searchState.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Buscar'),
              ),
            ],
          ),
        ),
        if (searchState.error != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              searchState.error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        if (searchState.pokemon != null)
          _PokemonCard(pokemon: searchState.pokemon!),
      ],
    );
  }
}

class _PokemonCard extends ConsumerWidget {
  final dynamic pokemon;

  const _PokemonCard({required this.pokemon});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final captureNotifier = ref.read(capturedPokemonsNotifierProvider.notifier);

    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (pokemon.image != null)
              Image.network(
                pokemon.image,
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image_not_supported, size: 100);
                },
              ),
            const SizedBox(height: 16),
            Text(
              pokemon.name ?? 'Pokemon desconocido',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                await captureNotifier.capturePokemon(pokemon);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('¡Pokémon capturado!')),
                  );
                }
              },
              icon: const Icon(Icons.catching_pokemon),
              label: const Text('Capturar'),
            ),
          ],
        ),
      ),
    );
  }
}
