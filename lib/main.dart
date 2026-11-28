import 'package:flutter/material.dart';
//import 'package:flutter_counter/Presentacion/Screens/pantalla.dart';
//import 'package:flutter_counter/Presentacion/Screens/funciones_gomez.dart';
//import 'package:flutter_counter/Presentacion/Screens/pantallanarvaez.dart';
import 'package:flutter_counter/Presentacion/Screens/pantalla_mateo.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amberAccent), home: PantallaMateo());
  }
}

