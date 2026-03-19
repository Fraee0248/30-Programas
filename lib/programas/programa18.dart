import 'package:flutter/material.dart';
import 'dart:math';

class Programa18 extends StatefulWidget {
  @override
  _Programa18State createState() => _Programa18State();
}

class _Programa18State extends State<Programa18> {
  TextEditingController aController = TextEditingController();
  TextEditingController bController = TextEditingController();
  TextEditingController cController = TextEditingController();

  String resultado = "";

  void calcular() {
    double a = double.parse(aController.text);
    double b = double.parse(bController.text);
    double c = double.parse(cController.text);

    if (a == 0) {
      setState(() {
        resultado =
            "Esta no es una ecuación cuadrática (a debe ser diferente de 0)";
      });
    } else {
      double discriminante = (b * b) - (4 * a * c);

      if (discriminante > 0) {
        double x1 = (-b + sqrt(discriminante)) / (2 * a);
        double x2 = (-b - sqrt(discriminante)) / (2 * a);

        setState(() {
          resultado = "El discriminante es positivo\nx1 = $x1\nx2 = $x2";
        });
      } else if (discriminante == 0) {
        double x = (-b) / (2 * a);

        setState(() {
          resultado = "El discriminante es 0\nx = $x";
        });
      } else {
        double real = (-b) / (2 * a);
        double imaginaria = sqrt(-discriminante) / (2 * a);

        setState(() {
          resultado =
              "El discriminante es negativo\n"
              "x1 = $real + i($imaginaria)\n"
              "x2 = $real - i($imaginaria)";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 18")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese coeficiente a"),
            ),

            SizedBox(height: 10),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese coeficiente b"),
            ),

            SizedBox(height: 10),

            TextField(
              controller: cController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese coeficiente c"),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: Text("Calcular")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
