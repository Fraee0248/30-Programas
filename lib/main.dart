import 'package:flutter/material.dart';
import 'menu.dart';

void main() {
  runApp(TreintaProgramas());
}

class TreintaProgramas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "30 Programas",
      home: MenuPrincipal(),
    );
  }
}
