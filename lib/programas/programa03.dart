import 'package:flutter/material.dart';

class Programa03 extends StatefulWidget {
  @override
  _Programa03State createState() => _Programa03State();
}

class _Programa03State extends State<Programa03> {
  TextEditingController montoController = TextEditingController();
  String resultado = "";

  void calcular() {
    double monto = double.parse(montoController.text);
    double descuento = 0;

    if (monto >= 100) {
      descuento = monto * 0.10;

      setState(() {
        resultado = "El monto $monto tiene un descuento del $descuento";
      });
    } else if (monto > 0 && monto < 100) {
      descuento = monto * 0.02;

      setState(() {
        resultado = "El monto $monto tiene un descuento del $descuento";
      });
    } else {
      setState(() {
        resultado = "Error: el monto no puede ser negativo";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 03")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: montoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese el monto"),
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
