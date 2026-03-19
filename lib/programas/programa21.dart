import 'package:flutter/material.dart';

class Programa21 extends StatefulWidget {
  @override
  _Programa21State createState() => _Programa21State();
}

class _Programa21State extends State<Programa21> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();

  String resultado = "";
  int contador = 1;

  void calcular() {
    double num1 = double.parse(num1Controller.text);

    if (num1 == 0) {
      setState(() {
        resultado = "FINAL DEL PROCESO";
      });
      return;
    }

    double num2 = double.parse(num2Controller.text);

    double suma = num1 + num2;
    double resta = num1 - num2;
    double multi = num1 * num2;
    double division = num2 != 0 ? num1 / num2 : 0;

    setState(() {
      resultado =
          """
PROCESO N° $contador

La suma es: $suma
La resta es: $resta
La multiplicación es: $multi
La división es: $division
""";
      contador++;
    });

    num1Controller.clear();
    num2Controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 21")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese primer número (0 para salir)",
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese segundo número"),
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
