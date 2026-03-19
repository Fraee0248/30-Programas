import 'package:flutter/material.dart';

class Programa17 extends StatefulWidget {
  @override
  _Programa17State createState() => _Programa17State();
}

class _Programa17State extends State<Programa17> {
  TextEditingController numeroController = TextEditingController();
  String resultado = "";

  void calcular() {
    double numero = double.parse(numeroController.text);
    double parteEntera = numero.truncateToDouble();

    if (numero == parteEntera) {
      setState(() {
        resultado = "No tiene parte fraccionaria";
      });
    } else {
      setState(() {
        resultado = "Tiene parte fraccionaria";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 17")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: numeroController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese un número"),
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
