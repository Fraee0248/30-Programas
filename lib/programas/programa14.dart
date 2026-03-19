import 'package:flutter/material.dart';

class Programa14 extends StatefulWidget {
  @override
  _Programa14State createState() => _Programa14State();
}

class _Programa14State extends State<Programa14> {
  TextEditingController numerosController = TextEditingController();
  String resultado = "";

  void calcular() {
    List<String> lista = numerosController.text.split(",");
    double suma = 0;

    if (lista.length == 100) {
      for (int i = 0; i < lista.length; i++) {
        suma += double.parse(lista[i]);
      }

      double media = suma / 100;

      setState(() {
        resultado = "La media de los 100 números es: $media";
      });
    } else {
      setState(() {
        resultado = "Debe ingresar exactamente 100 números";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 14")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: numerosController,
              decoration: InputDecoration(
                labelText: "Ingrese 100 números (separados por coma)",
              ),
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
