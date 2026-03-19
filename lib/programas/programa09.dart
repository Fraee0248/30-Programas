import 'package:flutter/material.dart';

class Programa09 extends StatefulWidget {
  @override
  _Programa09State createState() => _Programa09State();
}

class _Programa09State extends State<Programa09> {
  TextEditingController notaController = TextEditingController();

  int aprobadas = 0;
  int desaprobadas = 0;

  double sumaAprobadas = 0;
  double sumaDesaprobadas = 0;
  double sumaTotal = 0;

  int totalNotas = 0;

  String resultado = "";

  void agregarNota() {
    double nota = double.parse(notaController.text);

    totalNotas++;
    sumaTotal += nota;

    if (nota >= 70) {
      aprobadas++;
      sumaAprobadas += nota;
    } else {
      desaprobadas++;
      sumaDesaprobadas += nota;
    }

    notaController.clear();
  }

  void calcular() {
    double promAprobadas = aprobadas > 0 ? sumaAprobadas / aprobadas : 0;
    double promDesaprobadas = desaprobadas > 0
        ? sumaDesaprobadas / desaprobadas
        : 0;
    double promFinal = totalNotas > 0 ? sumaTotal / totalNotas : 0;

    setState(() {
      resultado =
          "Notas desaprobadas: $desaprobadas\n"
          "Notas aprobadas: $aprobadas\n"
          "Promedio aprobadas: ${promAprobadas.toStringAsFixed(2)}\n"
          "Promedio desaprobadas: ${promDesaprobadas.toStringAsFixed(2)}\n"
          "Promedio final: ${promFinal.toStringAsFixed(2)}";
    });
  }

  void reiniciar() {
    setState(() {
      aprobadas = 0;
      desaprobadas = 0;
      sumaAprobadas = 0;
      sumaDesaprobadas = 0;
      sumaTotal = 0;
      totalNotas = 0;
      resultado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 09")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: notaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese la nota"),
            ),

            SizedBox(height: 15),

            ElevatedButton(onPressed: agregarNota, child: Text("Agregar Nota")),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: calcular,
              child: Text("Calcular Resultados"),
            ),

            SizedBox(height: 10),

            ElevatedButton(onPressed: reiniciar, child: Text("Reiniciar")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
