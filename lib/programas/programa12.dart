import 'package:flutter/material.dart';

class Programa12 extends StatefulWidget {
  @override
  _Programa12State createState() => _Programa12State();
}

class _Programa12State extends State<Programa12> {
  late TextEditingController numerosController;

  String resultado = "";

  @override
  void initState() {
    super.initState();
    numerosController = TextEditingController();
  }

  @override
  void dispose() {
    numerosController.dispose();
    super.dispose();
  }

  void calcular() {
    String texto = numerosController.text;

    if (texto.isEmpty) {
      setState(() {
        resultado = "Ingrese al menos un número";
      });
      return;
    }

    List<String> lista = texto.split(",");

    int pares = 0;
    int impares = 0;
    int positivos = 0;
    int negativos = 0;

    for (var num in lista) {
      int n = int.tryParse(num.trim()) ?? 0;

      if (n % 2 == 0) {
        pares++;
      } else {
        impares++;
      }

      if (n >= 0) {
        positivos++;
      } else {
        negativos++;
      }
    }

    setState(() {
      resultado =
          "Pares: $pares\nImpares: $impares\nPositivos: $positivos\nNegativos: $negativos";
    });
  }

  void limpiar() {
    numerosController.clear();
    setState(() {
      resultado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 12")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Ingrese números separados por coma",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 10),

            TextField(
              controller: numerosController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ej: 1, -2, 3, 4, -5",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: calcular,
                    child: Text("Calcular"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: limpiar,
                    child: Text("Limpiar"),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
