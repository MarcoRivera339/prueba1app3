import 'dart:convert';
import 'package:flutter/material.dart';

class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista local"),
      ),
      body: listaCiudades(context),
    );
  }
}

// funcion lista traer una lista (LOCAL)
Future<List<dynamic>> leerLista(context) async {
  final jsonString =
      await DefaultAssetBundle.of(context).loadString("data/ciudades2.json");
  return json.decode(jsonString)['ciudades'];
}

// widget para ver la lista
Widget listaCiudades(context) {
  return FutureBuilder(
    future: leerLista(context),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        List data = snapshot.data as List;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];

            return ListTile(
              title: Text(item['nombre']),
              subtitle: Column(
                children: [
                  Text(item['provincia']),
                  Text(item['descripcion']),
                  Image.network(item['informacion']['imagen']),
                ],
              ),
            );
          },
        );
      } else {
        return Text("No hay data");
      }
    },
  );
}