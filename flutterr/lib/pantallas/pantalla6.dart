import 'package:flutter/material.dart';

class Pantalla6 extends StatelessWidget {
  const Pantalla6({super.key});

  final Map<String, String> infoLenguajes = const {
    "Python": "Lenguaje versátil, ideal para principiantes y ciencia de datos.",
    "JavaScript": "El lenguaje fundamental para el desarrollo web.",
    "Java": "Muy utilizado en aplicaciones empresariales y Android.",
    "C++": "Lenguaje potente ideal para sistemas y videojuegos.",
  };

  @override
  Widget build(BuildContext context) {
    // Recibe el lenguaje enviado desde la pantalla 5
    final String lenguaje = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(title: Text(lenguaje)),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: const Color(0xFF192734),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(lenguaje, style: const TextStyle(color: Color(0xFF1DA1F2), fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Text(infoLenguajes[lenguaje]!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 30),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Volver")),
            ],
          ),
        ),
      ),
    );
  }
}