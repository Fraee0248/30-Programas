import 'package:flutter/material.dart';

class Programa02 extends StatefulWidget {
  @override
  _Programa02State createState() => _Programa02State();
}

class _Programa02State extends State<Programa02> {
  TextEditingController sueldoController = TextEditingController();

  String resultado = "";

  void calcular() {
    double sueldo = double.parse(sueldoController.text);
    double descuento = 0;

    if (sueldo <= 1000) {
      descuento = 0;
    } else if (sueldo <= 2000) {
      descuento = sueldo * 0.05;
    } else {
      descuento = sueldo * 0.03;
    }

    double neto = sueldo - descuento;

    setState(() {
      resultado = "Descuento: $descuento\nSueldo Neto: $neto";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 02")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: sueldoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese el sueldo"),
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
