import 'package:flutter/material.dart';

class Programa27 extends StatefulWidget {
  @override
  _Programa27State createState() => _Programa27State();
}

class _Programa27State extends State<Programa27> {
  TextEditingController egresoController = TextEditingController();

  double cajaInicial = 371; // puedes poner 3.71 si quieres exacto
  double totalEgresos = 0;

  String resultado = "";

  void agregarEgreso() {
    double egreso = double.tryParse(egresoController.text) ?? 0;

    // condición de salida
    if (egreso == -1) {
      double restante = cajaInicial - totalEgresos;

      setState(() {
        resultado =
            "Total de egresos: $totalEgresos\nDinero en caja: $restante";
      });

      return;
    }

    // acumular egresos
    if (egreso >= 0) {
      totalEgresos += egreso;

      setState(() {
        resultado = "Egreso agregado: $egreso\nTotal actual: $totalEgresos";
      });
    } else {
      setState(() {
        resultado = "Error: el egreso no puede ser negativo";
      });
    }

    egresoController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 27")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Ingrese egresos (-1 para terminar)",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),

            TextField(
              controller: egresoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Egreso"),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: agregarEgreso, child: Text("Agregar")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
