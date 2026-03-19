import 'package:flutter/material.dart';

class Programa10 extends StatefulWidget {
  @override
  _Programa10State createState() => _Programa10State();
}

class _Programa10State extends State<Programa10> {
  TextEditingController numeroController = TextEditingController();
  String resultado = "";

  void calcular() {
    int numero = int.parse(numeroController.text);
    int suma = 0;

    int temp = numero;

    while (temp > 0) {
      suma += temp % 10;
      temp ~/= 10;
    }

    setState(() {
      resultado = "La suma de los dígitos de $numero es: $suma";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 10")),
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
