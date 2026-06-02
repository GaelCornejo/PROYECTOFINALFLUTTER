import 'package:flutter/material.dart';

// 1. Aquí deben estar TODAS tus pantallas importadas
import 'pantallas/pantalla1.dart';
import 'pantallas/pantalla2.dart';
import 'pantallas/pantalla3.dart';
import 'pantallas/pantalla4.dart';
import 'pantallas/pantalla5.dart'; // ¡Aquí está la 5!
import 'pantallas/pantalla6.dart'; // ¡Aquí está la 6!
import 'pantallas/pantalla7.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Proyecto Escolar',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF1DA1F2),
      ),
      initialRoute: '/',
      // 2. El mapa completo con todas las conexiones
      routes: {
        '/': (context) => const Pantalla1(),
        '/p2': (context) => const Pantalla2(),
        '/p3': (context) => const Pantalla3(),
        '/p4': (context) => const Pantalla4(),
        '/p5': (context) => const Pantalla5(), // Ruta añadida
        '/p6': (context) => const Pantalla6(), // Ruta añadida
        '/p7': (context) => const PantallaSiete(),
      },
    );
  }
}