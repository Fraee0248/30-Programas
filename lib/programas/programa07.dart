import 'package:flutter/material.dart';

class Programa07 extends StatefulWidget {
  @override
  _Programa07State createState() => _Programa07State();
}

class _Programa07State extends State<Programa07> {
  TextEditingController trabajadoresController = TextEditingController();
  TextEditingController horasController = TextEditingController();
  TextEditingController tarifaController = TextEditingController();

  String resultado = "";

  void calcular() {
    int n = int.parse(trabajadoresController.text);

    List<String> horasLista = horasController.text.split(",");
    List<String> tarifaLista = tarifaController.text.split(",");

    double sumaSalarios = 0;

    if (n > 0 && horasLista.length == n && tarifaLista.length == n) {
      for (int i = 0; i < n; i++) {
        double horas = double.parse(horasLista[i]);
        double tarifa = double.parse(tarifaLista[i]);

        double salario = horas * tarifa;

        sumaSalarios += salario;
      }

      setState(() {
        resultado = "La suma de los salarios es: $sumaSalarios";
      });
    } else {
      setState(() {
        resultado = "Error: verifique los datos ingresados";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 07")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: trabajadoresController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Cantidad de trabajadores",
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: horasController,
              decoration: InputDecoration(
                labelText: "Horas trabajadas (separadas por coma)",
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: tarifaController,
              decoration: InputDecoration(
                labelText: "Tarifa (separadas por coma)",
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
