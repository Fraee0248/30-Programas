import 'package:flutter/material.dart';
import 'dart:math';

class Programa22 extends StatefulWidget {
  @override
  _Programa22State createState() => _Programa22State();
}

class _Programa22State extends State<Programa22> {
  TextEditingController aController = TextEditingController();
  TextEditingController bController = TextEditingController();
  TextEditingController cController = TextEditingController();

  String resultado = "";

  void calcular() {
    double a = double.parse(aController.text);
    double b = double.parse(bController.text);
    double c = double.parse(cController.text);

    double s = (a + b + c) / 2;

    double area = sqrt(s * (s - a) * (s - b) * (s - c));

    setState(() {
      resultado = "El área del triángulo es: $area";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 22")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese lado A"),
            ),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese lado B"),
            ),

            TextField(
              controller: cController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese lado C"),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: Text("Calcular área")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
