import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/providers/pokemon_search_notifier.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/widgets/pokemon_search_widget.dart';

class PokemonScreen extends ConsumerStatefulWidget {
  const PokemonScreen({super.key});

  @override
  ConsumerState<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends ConsumerState<PokemonScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokémon App'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.search), text: 'Buscar'),
            Tab(icon: Icon(Icons.collections), text: 'Capturados'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [PokemonSearchWidget(), Text("Capturados")],
      ),
    );
  }
}
