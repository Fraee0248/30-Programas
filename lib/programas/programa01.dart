import 'package:flutter/material.dart';

class Programa01 extends StatefulWidget {
  @override
  _Programa01State createState() => _Programa01State();
}

class _Programa01State extends State<Programa01> {
  TextEditingController horasController = TextEditingController();
  TextEditingController tarifaController = TextEditingController();

  String resultado = "";

  void calcular() {
    double horas = double.parse(horasController.text);
    double tarifa = double.parse(tarifaController.text);
    double salario = 0;

    if (horas < 0) {
      setState(() {
        resultado = "Error: las horas trabajadas no pueden ser negativas";
      });
      return;
    }

    if (horas <= 40) {
      salario = horas * tarifa;
    } else {
      salario = (40 * tarifa) + ((horas - 40) * tarifa * 1.5);
    }

    setState(() {
      resultado = "Salario: $salario";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 01")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: horasController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Horas trabajadas"),
            ),

            SizedBox(height: 10),

            TextField(
              controller: tarifaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Tarifa por hora"),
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
