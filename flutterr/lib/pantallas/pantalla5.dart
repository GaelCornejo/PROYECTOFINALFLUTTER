import 'package:flutter/material.dart';

class Pantalla5 extends StatelessWidget {
  const Pantalla5({super.key});

  final List<String> lenguajes = const ["Python", "JavaScript", "Java", "C++"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(title: const Text("Lenguajes Populares")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lenguajes.length,
        itemBuilder: (context, index) => Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF192734),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ExpansionTile(
            title: Text(lenguajes[index], style: const TextStyle(color: Colors.white)),
            iconColor: const Color(0xFF1DA1F2),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/p6', arguments: lenguajes[index]),
                  child: const Text("Ver más detalles"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}