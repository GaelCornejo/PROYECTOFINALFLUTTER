import 'package:flutter/material.dart';

class Pantalla4 extends StatelessWidget {
  const Pantalla4({super.key});

  // Lista de retos con mayor profundidad de información
  final List<Map<String, String>> retos = const [
    {
      "titulo": "El Acertijo del Tren",
      "descripcion": "Un tren eléctrico viaja de norte a sur a 100 km/h. Si el viento sopla de este a oeste a 20 km/h, ¿hacia dónde va el humo?",
      "pista": "Analiza la naturaleza del vehículo.",
      "solucion": "Hacia ningún lado. ¡Es un tren eléctrico! No produce humo."
    },
    {
      "titulo": "El Enigma de la Edad",
      "descripcion": "Hace dos años, tenía la mitad de la edad que tendré dentro de dos años. ¿Cuántos años tengo ahora?",
      "pista": "Plantea una ecuación simple: x-2 = (x+2)/2",
      "solucion": "Tienes 6 años. (Hace 2 años tenías 4, y en 2 años tendrás 8. 4 es la mitad de 8)."
    },
    {
      "titulo": "La Secuencia de Fibonacci",
      "descripcion": "Observa: 1, 1, 2, 3, 5, 8, 13... ¿Cuál es la lógica detrás de esta serie y cuál es el siguiente número?",
      "pista": "Suma los dos números anteriores para obtener el siguiente.",
      "solucion": "El siguiente es 21. La lógica es que cada número es la suma de los dos precedentes (8+13=21)."
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Laboratorio Lógico"),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: retos.length,
        itemBuilder: (context, i) => Card(
          color: const Color(0xFF1F1F1F),
          margin: const EdgeInsets.only(bottom: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ExpansionTile(
            title: Text(
              retos[i]['titulo']!,
              style: const TextStyle(color: Color(0xFF1DA1F2), fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(retos[i]['descripcion']!, style: const TextStyle(color: Colors.white, fontSize: 15)),
                    const SizedBox(height: 15),
                    _buildSubExpansion("Pista", retos[i]['pista']!),
                    _buildSubExpansion("Solución", retos[i]['solucion']!),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para mantener el código limpio
  Widget _buildSubExpansion(String titulo, String contenido) {
    return ExpansionTile(
      title: Text(titulo, style: const TextStyle(fontSize: 14, color: Colors.white70)),
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(contenido, style: const TextStyle(color: Colors.greenAccent, fontStyle: FontStyle.italic)),
        ),
      ],
    );
  }
}