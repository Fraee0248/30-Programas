import 'package:flutter/material.dart';

class Programa16 extends StatefulWidget {
  @override
  _Programa16State createState() => _Programa16State();
}

class _Programa16State extends State<Programa16> {
  TextEditingController textoController = TextEditingController();
  String resultado = "";

  void calcular() {
    String texto = textoController.text.toLowerCase();
    String vocal = "";

    for (int i = 0; i < texto.length; i++) {
      String letra = texto[i];

      if (letra == "a" ||
          letra == "e" ||
          letra == "i" ||
          letra == "o" ||
          letra == "u") {
        vocal = letra;
        break;
      }
    }

    setState(() {
      if (vocal != "") {
        resultado = "La primera vocal ingresada fue: $vocal";
      } else {
        resultado = "No se encontró ninguna vocal";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 16")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: textoController,
              decoration: InputDecoration(labelText: "Ingrese caracteres"),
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
