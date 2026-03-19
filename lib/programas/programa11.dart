import 'package:flutter/material.dart';

class Programa11 extends StatefulWidget {
  @override
  _Programa11State createState() => _Programa11State();
}

class _Programa11State extends State<Programa11> {
  TextEditingController precioController = TextEditingController();
  TextEditingController cantidadController = TextEditingController();

  String resultado = "";

  void calcular() {
    double precio = double.parse(precioController.text);
    double cantidad = double.parse(cantidadController.text);

    double precioVenta = precio * cantidad;
    double iva = precioVenta * 0.15;
    double precioBruto = precioVenta + iva;

    double descuento = 0;

    if (precioBruto > 50) {
      descuento = precioBruto * 0.05;
    }

    double total = precioBruto - descuento;

    setState(() {
      resultado =
          "Datos de la factura\n\n"
          "Precio de venta: ${precioVenta.toStringAsFixed(2)}\n"
          "IVA (15%): ${iva.toStringAsFixed(2)}\n"
          "Precio bruto: ${precioBruto.toStringAsFixed(2)}\n"
          "Descuento: ${descuento.toStringAsFixed(2)}\n"
          "Total a pagar: ${total.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercicio 11")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Ingrese el precio"),
            ),

            SizedBox(height: 10),

            TextField(
              controller: cantidadController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Ingrese número de artículos",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcular,
              child: Text("Calcular Factura"),
            ),

            SizedBox(height: 20),

            Text(resultado, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
