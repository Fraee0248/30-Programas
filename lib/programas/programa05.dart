import 'package:flutter/material.dart';

class Programa05 extends StatefulWidget {
  @override
  _Programa05State createState() => _Programa05State();
}

class _Programa05State extends State<Programa05> {
  TextEditingController tiempoController = TextEditingController();
  String resultado = "";

  void calcular() {
    int tiempo = int.parse(tiempoController.text);

    if (tiempo > 0) {
      int dias = tiempo ~/ 1440;
      int x = tiempo % 1440;
      int horas = x ~/ 60;
      int minutos = x % 60;

      setState(() {
        resultado = "Equivale a $dias días con $horas horas y $minutos minutos";
      });
    } else {
      setState(() {
        resultado = "El tiempo no puede ser negativo";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 05")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: tiempoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese un tiempo en minutos",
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
