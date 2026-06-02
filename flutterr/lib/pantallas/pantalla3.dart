import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  final List<Map<String, String>> temas = const [
    {
      "titulo": "Variables", 
      "info": "Espacios en memoria que almacenan datos. Se definen mediante un tipo y un identificador.",
      "ejemplo": "int puntos = 100; // Define una variable entera",
      "uso": "Se usan en juegos para guardar el score o en formularios para guardar el nombre del usuario."
    },
    {
      "titulo": "Ciclos (Loops)", 
      "info": "Bloques de código que se repiten mientras una condición sea verdadera.",
      "ejemplo": "for(int i=0; i<10; i++) { print(i); }",
      "uso": "Recorrer listas de productos, procesar bases de datos o animaciones automáticas."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(title: const Text("Fundamentos"), backgroundColor: Colors.transparent),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: temas.length,
        itemBuilder: (context, i) => Card(
          color: const Color(0xFF1F1F1F),
          margin: const EdgeInsets.only(bottom: 20),
          child: ExpansionTile(
            title: Text(temas[i]['titulo']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Concepto:", style: TextStyle(color: Color(0xFF1DA1F2))),
                    Text(temas[i]['info']!, style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 10),
                    Text("Código:", style: TextStyle(color: Color(0xFF1DA1F2))),
                    Container(padding: EdgeInsets.all(8), color: Colors.black, child: Text(temas[i]['ejemplo']!, style: TextStyle(fontFamily: 'Courier', color: Colors.greenAccent))),
                    SizedBox(height: 10),
                    Text("Uso práctico:", style: TextStyle(color: Color(0xFF1DA1F2))),
                    Text(temas[i]['uso']!, style: TextStyle(color: Colors.white70)),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}