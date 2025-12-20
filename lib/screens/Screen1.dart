import 'package:flutter/material.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  TextEditingController salarioCtrl = TextEditingController();
  TextEditingController opcionPaisCtrl = TextEditingController();

  List<String> paises = ["España", "México", "Argentina", "Colombia"];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Ingrese salario bruto:"),
        TextField(controller: salarioCtrl),

        const Text("Seleccione país (opción):"),
        Text("1. ${paises[0]} (21%)"),
        Text("2. ${paises[1]} (30%)"),
        Text("3. ${paises[2]} (35%)"),
        Text("4. ${paises[3]} (19%)"),

        const Text("Ingrese opción (1-4):"),
        TextField(controller: opcionPaisCtrl),

        ElevatedButton(
          onPressed: () {
            String respuesta = calcular();
            mensaje(context, respuesta);
          },
          child: const Text("Calcular"),
        ),
      ],
    );
  }

  double impuestoPorOpcion(int opcion) {
    switch (opcion) {
      case 1:
        return 0.21; // España
      case 2:
        return 0.30; // México
      case 3:
        return 0.35; // Argentina
      case 4:
        return 0.19; // Colombia
    }
    return -1;
  }

  String calcular() {
    double bruto = double.parse(salarioCtrl.text);
    int opcion = int.parse(opcionPaisCtrl.text);

    double tasa = impuestoPorOpcion(opcion);

    if (tasa == -1) {
      return "ERROR: Opción no válida.";
    }

    double descontado = bruto * tasa;
    double neto = bruto - descontado;

    String paisElegido = paises[opcion - 1];

    return "País: $paisElegido\n"
        "Salario neto: $neto\n"
        "Monto descontado por impuestos: $descontado";
  }

  void mensaje(context, respuesta) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("SALARIO"),
          content: Text(respuesta),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Aceptar"),
            ),
          ],
        );
      },
    );
  }
}