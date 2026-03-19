import 'package:flutter/material.dart';

class Programa25 extends StatefulWidget {
  @override
  _Programa25State createState() => _Programa25State();
}

class _Programa25State extends State<Programa25> {
  TextEditingController consumoController = TextEditingController();

  int contador = 0;
  double total = 0;

  String resultado = "";

  void agregarConsumo() {
    if (contador >= 130) {
      return;
    }

    double consumo = double.parse(consumoController.text);
    double pago = consumo;

    if (consumo > 130) {
      pago = consumo - (consumo * 0.15);
    }

    total += pago;
    contador++;

    consumoController.clear();

    if (contador == 130) {
      setState(() {
        resultado = "El total de los consumos es: $total\nFIN DEL PROCESO";
      });
    } else {
      setState(() {
        resultado = "Consumo $contador agregado";
      });
    }
  }

  void reiniciar() {
    setState(() {
      contador = 0;
      total = 0;
      resultado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 25")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Consumos ingresados: $contador / 130"),

            SizedBox(height: 10),

            TextField(
              controller: consumoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese consumo"),
            ),

            SizedBox(height: 15),

            ElevatedButton(
              onPressed: agregarConsumo,
              child: Text("Agregar consumo"),
            ),

            SizedBox(height: 10),

            ElevatedButton(onPressed: reiniciar, child: Text("Reiniciar")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
