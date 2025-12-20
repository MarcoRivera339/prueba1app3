import 'package:flutter/material.dart';
import 'package:prueba1/navigations/BottomTap.dart';

void main() {
  runApp(const Prueba1());
}

class Prueba1 extends StatelessWidget {
  const Prueba1({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Cuerpo());
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Prueba 1"),
        actions: [
          ElevatedButton(
            onPressed: () => mensaje(context),
            child: const Text(
              "Informacion",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

// mensaje
void mensaje(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return const AlertDialog(
        title: Text("Ejercicios de Programación"),
        content: Text(
          "Programador: Marco Rivera\n"
          "Carrera: Desarrollo de Software",
        ),
      );
    },
  );
}