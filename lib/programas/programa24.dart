import 'package:flutter/material.dart';
import 'dart:math';

class Programa24 extends StatefulWidget {
  @override
  _Programa24State createState() => _Programa24State();
}

class _Programa24State extends State<Programa24> {
  TextEditingController radioController = TextEditingController();
  String resultado = "";

  void calcular() {
    double radio = double.parse(radioController.text);

    double longitud = 2 * pi * radio;
    double area = pi * pow(radio, 2);
    double volumen = (4 / 3) * pi * pow(radio, 3);

    setState(() {
      resultado =
          """
Longitud de la circunferencia: ${longitud.toStringAsFixed(2)}
Área del círculo: ${area.toStringAsFixed(2)}
Volumen de la esfera: ${volumen.toStringAsFixed(2)}
""";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 24")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: radioController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese el radio"),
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
