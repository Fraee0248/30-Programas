import 'package:flutter/material.dart';
import 'dart:math';

class Programa23 extends StatefulWidget {
  @override
  _Programa23State createState() => _Programa23State();
}

class _Programa23State extends State<Programa23> {
  TextEditingController aController = TextEditingController();
  TextEditingController bController = TextEditingController();

  String resultado = "";

  void calcular() {
    double a = double.parse(aController.text);
    double b = double.parse(bController.text);

    double hipotenusa = sqrt(pow(a, 2) + pow(b, 2));

    setState(() {
      resultado = "La hipotenusa es: $hipotenusa";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 23")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese primer cateto"),
            ),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese segundo cateto"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcular,
              child: Text("Calcular hipotenusa"),
            ),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
