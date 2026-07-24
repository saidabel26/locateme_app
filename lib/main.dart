import 'package:flutter/material.dart';
import 'screens/input_screen.dart';

// Autor: Said De Oleo Reyes | Matrícula: 2024-1789
// Comentario 1: Punto de entrada principal de la aplicación.
void main() {
  runApp(const LocateMeApp());
}

class LocateMeApp extends StatelessWidget {
  const LocateMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LocateMe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const InputScreen(),
    );
  }
}
