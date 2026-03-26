import 'package:flutter/material.dart';
import 'programas/programa01.dart';
import 'programas/programa02.dart';
import 'programas/programa03.dart';
import 'programas/programa04.dart';
import 'programas/programa05.dart';
import 'programas/programa06.dart';
import 'programas/programa07.dart';
import 'programas/programa08.dart';
import 'programas/programa09.dart';
import 'programas/programa10.dart';
import 'programas/programa11.dart';
import 'programas/programa12.dart';
import 'programas/programa13.dart';
import 'programas/programa14.dart';
import 'programas/programa15.dart';
import 'programas/programa16.dart';
import 'programas/programa17.dart';
import 'programas/programa18.dart';
import 'programas/programa19.dart';
import 'programas/programa20.dart';
import 'programas/programa21.dart';
import 'programas/programa22.dart';
import 'programas/programa23.dart';
import 'programas/programa24.dart';
import 'programas/programa25.dart';
import 'programas/programa26.dart';
import 'programas/programa27.dart';
import 'programas/programa28.dart';
import 'programas/programa29.dart';
import 'programas/programa30.dart';

class MenuPrincipal extends StatefulWidget {
  @override
  _MenuPrincipalState createState() => _MenuPrincipalState();
}

class _MenuPrincipalState extends State<MenuPrincipal> {
  late TextEditingController buscadorController;

  final List<Map<String, dynamic>> programas = [
    {"titulo": "Ejercicio 1", "pantalla": Programa01()},
    {"titulo": "Ejercicio 2", "pantalla": Programa02()},
    {"titulo": "Ejercicio 3", "pantalla": Programa03()},
    {"titulo": "Ejercicio 4", "pantalla": Programa04()},
    {"titulo": "Ejercicio 5", "pantalla": Programa05()},
    {"titulo": "Ejercicio 6", "pantalla": Programa06()},
    {"titulo": "Ejercicio 7", "pantalla": Programa07()},
    {"titulo": "Ejercicio 8", "pantalla": Programa08()},
    {"titulo": "Ejercicio 9", "pantalla": Programa09()},
    {"titulo": "Ejercicio 10", "pantalla": Programa10()},
    {"titulo": "Ejercicio 11", "pantalla": Programa11()},
    {"titulo": "Ejercicio 12", "pantalla": Programa12()},
    {"titulo": "Ejercicio 13", "pantalla": Programa13()},
    {"titulo": "Ejercicio 14", "pantalla": Programa14()},
    {"titulo": "Ejercicio 15", "pantalla": Programa15()},
    {"titulo": "Ejercicio 16", "pantalla": Programa16()},
    {"titulo": "Ejercicio 17", "pantalla": Programa17()},
    {"titulo": "Ejercicio 18", "pantalla": Programa18()},
    {"titulo": "Ejercicio 19", "pantalla": Programa19()},
    {"titulo": "Ejercicio 20", "pantalla": Programa20()},
    {"titulo": "Ejercicio 21", "pantalla": Programa21()},
    {"titulo": "Ejercicio 22", "pantalla": Programa22()},
    {"titulo": "Ejercicio 23", "pantalla": Programa23()},
    {"titulo": "Ejercicio 24", "pantalla": Programa24()},
    {"titulo": "Ejercicio 25", "pantalla": Programa25()},
    {"titulo": "Ejercicio 26", "pantalla": Programa26()},
    {"titulo": "Ejercicio 27", "pantalla": Programa27()},
    {"titulo": "Ejercicio 28", "pantalla": Programa28()},
    {"titulo": "Ejercicio 29", "pantalla": Programa29()},
    {"titulo": "Ejercicio 30", "pantalla": Programa30()},
  ];

  List<Map<String, dynamic>> filtrados = [];

  @override
  void initState() {
    super.initState();
    buscadorController = TextEditingController();
    filtrados = programas;
  }

  @override
  void dispose() {
    buscadorController.dispose();
    super.dispose();
  }

  void buscar(String texto) {
    setState(() {
      filtrados = programas.where((p) {
        return p["titulo"].toLowerCase().contains(texto.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menú de Programas")),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            // 🔍 BUSCADOR
            TextField(
              controller: buscadorController,
              onChanged: buscar,
              decoration: InputDecoration(
                labelText: "Buscar ejercicio...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            // 📋 LISTA
            Expanded(
              child: ListView.builder(
                itemCount: filtrados.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(filtrados[index]["titulo"]),
                    trailing: Icon(Icons.arrow_forward),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => filtrados[index]["pantalla"],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
