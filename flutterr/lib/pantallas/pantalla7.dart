import 'dart:convert'; // Para transformar las respuestas a formato JSON

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Librería http para conectar con Node.js

class PantallaSiete extends StatefulWidget {
  const PantallaSiete({super.key});

  @override
  State<PantallaSiete> createState() => _PantallaSieteState();
}

class _PantallaSieteState extends State<PantallaSiete> {
  final TextEditingController _nombreController = TextEditingController();
  
  // Mapa para guardar las respuestas: el índice es la pregunta, el valor es la respuesta
  Map<int, String> respuestas = {};

  // Tus 10 preguntas
  final List<String> listaPreguntas = [
    "1. ¿Qué es un algoritmo?",
    "2. ¿Qué es una variable?",
    "3. ¿Para qué sirve el comando print()?",
    "4. ¿Qué es un lenguaje de programación?",
    "5. ¿Qué es un ciclo (loop)?",
    "6. ¿Qué es la compilación?",
    "7. ¿Qué es una función?",
    "8. ¿Qué es la sintaxis?",
    "9. ¿Qué significa 'debuguear'?",
    "10. ¿Qué es un IDE?",
  ];

  // Función corregida para enviar los datos a tu servidor local en el navegador
  Future<void> enviarDatosAlServidor() async {
   // Reemplaza tu URL anterior por esta:
final url = Uri.parse('http://localhost:3000/guardar');

    try {
      // SOLUCIÓN AL ERROR: Convertimos las llaves del mapa de 'int' a 'String'
      // para que json.encode pueda procesarlo correctamente sin romper la app.
      final respuestasCorregidas = respuestas.map(
        (key, value) => MapEntry(key.toString(), value),
      );

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "nombre": _nombreController.text,
          "respuestas": respuestasCorregidas, // Enviamos el mapa con llaves de texto
        }),
      );

      if (response.statusCode == 200) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              backgroundColor: const Color(0xFF1E2732),
              title: const Text("¡Éxito!", style: TextStyle(color: Colors.white)),
              content: const Text("Tus respuestas se guardaron en MongoDB Atlas.", style: TextStyle(color: Colors.white)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text("OK", style: TextStyle(color: Color(0xFF1DA1F2))),
                ),
              ],
            ),
          );
        }
      } else {
        print("Error en el servidor: ${response.statusCode}");
      }
    } catch (e) {
      print("Error al conectar con el servidor: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF15202B),
      appBar: AppBar(
        title: const Text("Cuestionario"),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Color(0xFF1DA1F2)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            // Campo para el nombre
            TextField(
              controller: _nombreController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "Escribe tu nombre aquí",
                hintStyle: TextStyle(color: Color(0xFF8899A6)),
                filled: true,
                fillColor: Color(0xFF1E2732),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            
            // Generador dinámico de preguntas
            ...List.generate(listaPreguntas.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(listaPreguntas[index], style: const TextStyle(color: Colors.white, fontSize: 16)),
                    TextField(
                      onChanged: (val) => respuestas[index] = val,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: "Tu respuesta...", 
                        hintStyle: TextStyle(color: Colors.grey),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF1DA1F2)),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            
            const SizedBox(height: 20),
            
            // Botón de envío a la nube
            ElevatedButton(
              onPressed: enviarDatosAlServidor,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1DA1F2),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Enviar cuestionario",
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}