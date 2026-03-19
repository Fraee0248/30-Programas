import 'package:flutter/material.dart';

class Programa08 extends StatefulWidget {
  @override
  _Programa08State createState() => _Programa08State();
}

class _Programa08State extends State<Programa08> {
  TextEditingController horasController = TextEditingController();
  TextEditingController tarifaController = TextEditingController();

  String resultado = "";

  void calcular() {
    double horas = double.parse(horasController.text);
    double tarifa = double.parse(tarifaController.text);

    double salario = horas * tarifa;

    setState(() {
      resultado = "El salario del trabajador es: $salario";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 08")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: horasController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese horas trabajadas",
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: tarifaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese la tarifa"),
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
