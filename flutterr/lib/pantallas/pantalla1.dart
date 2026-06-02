import 'package:flutter/material.dart';

class Pantalla1 extends StatelessWidget {
  const Pantalla1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gris más claro (estilo modo oscuro elegante)
      backgroundColor: const Color(0xFF121212), 
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icono de programación con color de acento
              const Icon(
                Icons.terminal_rounded, 
                size: 100, 
                color: Color(0xFF1DA1F2),
              ),
              const SizedBox(height: 40),
              
              const Text(
                "Aquí comienza tu aventura en programación",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 60),
              
              // Botón con navegación funcional
              ElevatedButton(
                onPressed: () {
                  // Navega a la pantalla 2 definida en las rutas del main.dart
                  Navigator.pushNamed(context, '/p2');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1DA1F2), // Azul estilo Twitter
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  "Comenzar",
                  style: TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}