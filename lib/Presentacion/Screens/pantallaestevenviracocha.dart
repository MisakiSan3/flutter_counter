import 'package:flutter/material.dart';

class PantallaEstevenViracocha extends StatefulWidget {
  const PantallaEstevenViracocha({super.key});

  @override
  State<PantallaEstevenViracocha> createState() =>
      _PantallaEstevenViracochaState();
}

class _PantallaEstevenViracochaState extends State<PantallaEstevenViracocha> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla Esteven'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              setState(() {
                contador = 0;
              });
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style: const TextStyle(
                fontSize: 120,
                fontWeight: FontWeight.w200,
              ),
            ),
            Text(
              contador == 1 ? 'Click' : 'Clicks',
              style: const TextStyle(fontSize: 25),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          BotonPersonalizado(
            icono: Icons.add,
            onPressed: () {
              setState(() {
                contador++;
              });
            },
          ),
          const SizedBox(height: 10),
          BotonPersonalizado(
            icono: Icons.remove,
            onPressed: () {
              if (contador == 0) return;
              setState(() {
                contador--;
              });
            },
          ),
          const SizedBox(height: 10),
          BotonPersonalizado(
            icono: Icons.refresh,
            onPressed: () {
              setState(() {
                contador = 0;
              });
            },
          ),
        ],
      ),
    );
  }
}

class BotonPersonalizado extends StatelessWidget {
  final IconData icono;
  final VoidCallback? onPressed;

  const BotonPersonalizado({
    super.key,
    required this.icono,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: null,
      elevation: 6,
      onPressed: onPressed,
      child: Icon(icono),
    );
  }
}