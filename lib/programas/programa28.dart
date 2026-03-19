import 'package:flutter/material.dart';

class Programa28 extends StatefulWidget {
  @override
  _Programa28State createState() => _Programa28State();
}

class _Programa28State extends State<Programa28> {
  TextEditingController nota1Controller = TextEditingController();
  TextEditingController nota2Controller = TextEditingController();

  String resultado = "";

  void calcular() {
    double nota1 = double.parse(nota1Controller.text);
    double nota2 = double.parse(nota2Controller.text);

    if (nota1 >= 0 && nota1 <= 20 && nota2 >= 0 && nota2 <= 20) {
      double promedio = (nota1 + nota2) / 2;

      if (promedio >= 10.5) {
        setState(() {
          resultado = "Promedio: $promedio\nAprobado";
        });
      } else {
        setState(() {
          resultado = "Promedio: $promedio\nDesaprobado";
        });
      }
    } else {
      setState(() {
        resultado = "ERROR... Las notas deben estar entre 0 y 20";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 28")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nota1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese primera nota"),
            ),

            SizedBox(height: 20),

            TextField(
              controller: nota2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese segunda nota"),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: Text("Calcular")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
