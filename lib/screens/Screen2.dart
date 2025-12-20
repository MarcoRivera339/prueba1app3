import 'package:flutter/material.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  TextEditingController totalCtrl = TextEditingController();
  TextEditingController personasCtrl = TextEditingController();
  TextEditingController propinaSiNoCtrl = TextEditingController();
  TextEditingController porcentajePropinaCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Total de la cuenta:"),
        TextField(controller: totalCtrl),

        const Text("Número de personas:"),
        TextField(controller: personasCtrl),

        const Text("¿Agregar propina? (SI / NO):"),
        TextField(controller: propinaSiNoCtrl),

        const Text("Porcentaje de propina (solo si SI):"),
        TextField(controller: porcentajePropinaCtrl),

        ElevatedButton(
          onPressed: () {
            String respuesta = calcularCuenta();
            mensaje(context, respuesta);
          },
          child: const Text("Calcular"),
        ),
      ],
    );
  }

  String calcularCuenta() {
    double total = double.parse(totalCtrl.text);
    int personas = int.parse(personasCtrl.text);

    String opcion = propinaSiNoCtrl.text;

    double totalFinal = total;

    if (opcion == "SI" || opcion == "si" || opcion == "Si") {
      double porcentaje = double.parse(porcentajePropinaCtrl.text);
      double propina = total * (porcentaje / 100);
      totalFinal = total + propina;
    }

    double cuota = totalFinal / personas;

    return "Cuota por persona: $cuota";
  }

  void mensaje(context, respuesta) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("CUENTA"),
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