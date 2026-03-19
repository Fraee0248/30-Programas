import 'package:flutter/material.dart';

class Programa19 extends StatefulWidget {
  @override
  _Programa19State createState() => _Programa19State();
}

class _Programa19State extends State<Programa19> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();

  String resultado = "";
  int contador = 0;

  void calcular() {
    if (contador >= 10) {
      setState(() {
        resultado = "Final del proceso (ya se realizaron 10 operaciones)";
      });
      return;
    }

    double num1 = double.parse(num1Controller.text);
    double num2 = double.parse(num2Controller.text);

    double suma = num1 + num2;
    double resta = num1 - num2;
    double multiplicacion = num1 * num2;
    String division;

    if (num2 != 0) {
      division = (num1 / num2).toString();
    } else {
      division = "No se puede dividir entre 0";
    }

    contador++;

    setState(() {
      resultado =
          "Proceso N° $contador\n"
          "La suma es: $suma\n"
          "La resta es: $resta\n"
          "La multiplicación es: $multiplicacion\n"
          "La división es: $division";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 19")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese primer número"),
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
