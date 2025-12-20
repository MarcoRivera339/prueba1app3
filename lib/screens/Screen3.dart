import 'package:flutter/material.dart';

class Screen3 extends StatefulWidget {
  const Screen3({super.key});

  @override
  State<Screen3> createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  TextEditingController volumenCtrl = TextEditingController();
  TextEditingController tiempoCtrl = TextEditingController();
  TextEditingController factorCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("Volumen a infundir (mL):"),
        TextField(controller: volumenCtrl),

        const Text("Tiempo (horas):"),
        TextField(controller: tiempoCtrl),

        const Text("Factor de goteo (ej: 20 gotas/mL):"),
        TextField(controller: factorCtrl),

        ElevatedButton(
          onPressed: () {
            String respuesta = calcularGotas();
            mensaje(context, respuesta);
          },
          child: const Text("Calcular"),
        ),
      ],
    );
  }

  String calcularGotas() {
    double volumen = double.parse(volumenCtrl.text);
    double tiempo = double.parse(tiempoCtrl.text);
    double factor = double.parse(factorCtrl.text);

    if (tiempo == 0) {
      return "Error: el tiempo debe ser mayor a 0.";
    }

    double gotasMin = (volumen * factor) / (tiempo * 60);

    return "Gotas/min: $gotasMin";
  }

  void mensaje(context, respuesta) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("GOTEO"),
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
