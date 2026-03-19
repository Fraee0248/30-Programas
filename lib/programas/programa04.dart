import 'package:flutter/material.dart';

class Programa04 extends StatefulWidget {
  @override
  _Programa04State createState() => _Programa04State();
}

class _Programa04State extends State<Programa04> {
  TextEditingController segundosController = TextEditingController();
  String resultado = "";

  void calcular() {
    int segundos = int.parse(segundosController.text);

    if (segundos < 60 && segundos > 0) {
      int segundosRestantes = 60 - segundos;

      setState(() {
        resultado =
            "Le falta $segundosRestantes segundos para convertirse en minuto";
      });
    } else if (segundos >= 60) {
      int minutos = segundos ~/ 60;
      int segundosRestantes = segundos % 60;

      setState(() {
        resultado =
            "Equivale a $minutos minutos y le faltan $segundosRestantes segundos para convertirse en minuto";
      });
    } else {
      setState(() {
        resultado = "La cantidad de segundos debe ser un número positivo";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 04")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: segundosController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese el tiempo en segundos",
              ),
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
