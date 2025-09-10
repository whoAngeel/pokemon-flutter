import 'package:flutter/material.dart';
import 'package:flutter_tutorial/features/pokemon/presentation/screens/pokemons_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tutorial/core/injection/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Configurar dependencias
  await configureDependencies();

  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const PokemonScreen(),
      title: "Pokémon App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}
