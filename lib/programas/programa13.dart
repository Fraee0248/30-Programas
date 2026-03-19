import 'package:flutter/material.dart';

class Programa13 extends StatefulWidget {
  @override
  _Programa13State createState() => _Programa13State();
}

class _Programa13State extends State<Programa13> {
  TextEditingController numeroController = TextEditingController();
  String resultado = "";

  void calcular() {
    int numero = int.parse(numeroController.text);
    int factorial = 1;

    for (int i = 1; i <= numero; i++) {
      factorial *= i;
    }

    setState(() {
      resultado = "Factorial:\n$numero! = $factorial";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 13")),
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

            ElevatedButton(
              onPressed: calcular,
              child: Text("Calcular Factorial"),
            ),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
