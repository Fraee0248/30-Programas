import 'package:flutter/material.dart';

class Programa26 extends StatefulWidget {
  @override
  _Programa26State createState() => _Programa26State();
}

class _Programa26State extends State<Programa26> {
  TextEditingController nController = TextEditingController();
  String resultado = "";

  void calcular() {
    int n = int.parse(nController.text);

    if (n < 8) {
      setState(() {
        resultado = "Error: el número debe ser mayor o igual a 8";
      });
      return;
    }

    int suma = 0;

    for (int i = 8; i <= n; i++) {
      suma += i;
    }

    setState(() {
      resultado = "La suma desde 8 hasta $n es: $suma";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 26")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese el número N"),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: Text("Calcular suma")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
