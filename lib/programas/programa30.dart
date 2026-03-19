import 'package:flutter/material.dart';

class Programa30 extends StatefulWidget {
  @override
  _Programa30State createState() => _Programa30State();
}

class _Programa30State extends State<Programa30> {
  TextEditingController c1Controller = TextEditingController();
  TextEditingController c2Controller = TextEditingController();
  TextEditingController c3Controller = TextEditingController();
  TextEditingController c4Controller = TextEditingController();
  TextEditingController c5Controller = TextEditingController();

  String resultado = "";

  void verificar() {
    String c1 = c1Controller.text.toLowerCase();
    String c2 = c2Controller.text.toLowerCase();
    String c3 = c3Controller.text.toLowerCase();
    String c4 = c4Controller.text.toLowerCase();
    String c5 = c5Controller.text.toLowerCase();

    if (c1 != "tienes") {
      setState(() {
        resultado = "TE EQUIVOCASTE DE FIESTA";
      });
    } else if (c2 != "que ser") {
      setState(() {
        resultado = "TE EQUIVOCASTE DE FIESTA";
      });
    } else if (c3 != "invitado") {
      setState(() {
        resultado = "TE EQUIVOCASTE DE FIESTA";
      });
    } else if (c4 != "para") {
      setState(() {
        resultado = "TE EQUIVOCASTE DE FIESTA";
      });
    } else if (c5 != "ingresar") {
      setState(() {
        resultado = "TE EQUIVOCASTE DE FIESTA";
      });
    } else {
      setState(() {
        resultado = "BIENVENIDO A LA FIESTA 🎉";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Ejercicio 30: Claves: tienes, que ser, invitado, para, ingresar.",
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: c1Controller,
                decoration: InputDecoration(labelText: "Primera clave"),
              ),

              TextField(
                controller: c2Controller,
                decoration: InputDecoration(labelText: "Segunda clave"),
              ),

              TextField(
                controller: c3Controller,
                decoration: InputDecoration(labelText: "Tercera clave"),
              ),

              TextField(
                controller: c4Controller,
                decoration: InputDecoration(labelText: "Cuarta clave"),
              ),

              TextField(
                controller: c5Controller,
                decoration: InputDecoration(labelText: "Quinta clave"),
              ),

              SizedBox(height: 20),

              ElevatedButton(onPressed: verificar, child: Text("Verificar")),

              SizedBox(height: 20),

              Text(resultado, style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
