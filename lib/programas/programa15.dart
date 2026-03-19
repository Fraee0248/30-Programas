import 'package:flutter/material.dart';

class Programa15 extends StatefulWidget {
  @override
  _Programa15State createState() => _Programa15State();
}

class _Programa15State extends State<Programa15> {
  String resultado = "";

  void calcular() {
    int suma = 0;
    int producto = 1;

    for (int i = 20; i <= 400; i++) {
      if (i % 2 == 0) {
        suma += i;
        producto *= i;
      }
    }

    setState(() {
      resultado =
          "Rango: números pares del 20 al 400\n"
          "La suma es: $suma\n"
          "El producto es: $producto";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 15")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(onPressed: calcular, child: Text("Calcular")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
