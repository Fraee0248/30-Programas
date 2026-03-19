import 'package:flutter/material.dart';

class Programa29 extends StatefulWidget {
  @override
  _Programa29State createState() => _Programa29State();
}

class _Programa29State extends State<Programa29> {
  TextEditingController deportesController = TextEditingController();
  String resultado = "";

  void calcular() {
    List<String> lista = deportesController.text.toLowerCase().split(",");

    int voley = 0;
    int futbol = 0;
    int basquet = 0;
    int ajedrez = 0;
    int errores = 0;

    for (int i = 0; i < lista.length; i++) {
      String deporte = lista[i].trim();

      if (deporte == "voley") {
        voley++;
      } else if (deporte == "futbol") {
        futbol++;
      } else if (deporte == "basquet") {
        basquet++;
      } else if (deporte == "ajedrez") {
        ajedrez++;
      } else {
        errores++;
      }
    }

    setState(() {
      resultado =
          "Cantidad de vóley: $voley\n"
          "Cantidad de fútbol: $futbol\n"
          "Cantidad de básquet: $basquet\n"
          "Cantidad de ajedrez: $ajedrez\n"
          "Errores: $errores";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 29")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: deportesController,
              decoration: InputDecoration(
                labelText: "Ingrese deportes (separados por coma)",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: Text("Calcular")),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
