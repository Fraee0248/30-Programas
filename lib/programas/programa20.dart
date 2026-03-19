import 'package:flutter/material.dart';
import 'dart:math';

class Programa20 extends StatefulWidget {
  @override
  _Programa20State createState() => _Programa20State();
}

class _Programa20State extends State<Programa20> {
  TextEditingController numeroController = TextEditingController();
  String resultado = "";
  int contador = 1;

  void procesar() {
    double numero = double.parse(numeroController.text);

    if (numero == 0) {
      setState(() {
        resultado = "FINAL DEL PROCESO";
      });
      return;
    }

    double cubo = pow(numero, 3).toDouble();
    double raiz = sqrt(numero);

    setState(() {
      resultado =
          """
PROCESO N° $contador

El cubo es: $cubo
La raíz cuadrada es: $raiz
""";
      contador++;
    });

    numeroController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 20")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: numeroController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese un número (0 para salir)",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: procesar, child: Text("Calcular")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
