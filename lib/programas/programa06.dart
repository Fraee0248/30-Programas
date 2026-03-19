import 'package:flutter/material.dart';

class Programa06 extends StatefulWidget {
  @override
  _Programa06State createState() => _Programa06State();
}

class _Programa06State extends State<Programa06> {
  TextEditingController numeroController = TextEditingController();
  String resultado = "";

  void calcular() {
    int n = int.parse(numeroController.text);
    int suma = 0;
    String serie = "";

    if (n > 0) {
      for (int i = 1; i <= n; i++) {
        suma += i;
        serie += "$i ";
      }

      setState(() {
        resultado = "Serie: $serie\nLa suma de la serie es: $suma";
      });
    } else {
      setState(() {
        resultado = "El número debe ser positivo";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 06")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: numeroController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese el número N"),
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
