import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Hoja de Vida",

      theme: ThemeData(primarySwatch: Colors.teal),

      home: const HomePage(),
    );
  }
}
