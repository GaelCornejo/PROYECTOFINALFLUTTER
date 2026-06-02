import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Menú Principal"),
        centerTitle: true,
      ),
      body: Center(
        // Wrap acomoda los elementos automáticamente y los centra
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 20, // Espacio horizontal entre tarjetas
              runSpacing: 20, // Espacio vertical entre tarjetas
              children: [
                _buildMenuCard(context, "Temas Básicos", Icons.layers, '/p3'),
                _buildMenuCard(context, "Lógica", Icons.psychology, '/p4'),
                _buildMenuCard(context, "Lenguaje", Icons.code, '/p5'),
                _buildMenuCard(context, "Cuestionario", Icons.quiz, '/p7'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String titulo, IconData icono, String ruta) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, ruta),
      child: Container(
        // Tamaños fijos para que no se estiren en el navegador
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: const Color(0xFF1F1F1F),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF1DA1F2).withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 45, color: const Color(0xFF1DA1F2)),
            const SizedBox(height: 12),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}