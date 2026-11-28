import 'package:flutter/material.dart';

class Gomez extends StatefulWidget {
  const Gomez({super.key});
  @override
  State<Gomez> createState() => _GomezState();
}

class _GomezState extends State<Gomez> {
  int contador = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Bar de Isak Gómez'),
        leading: IconButton(
          icon: const Icon(Icons.refresh_rounded),
          onPressed: () {
            Navigator.pop(context);
          },
          
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              setState(() {
                contador = 0;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              setState(() {
                contador = 0;
              });
            },
          )
        ],
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style:
                  const TextStyle(fontSize: 160, fontWeight: FontWeight.w100),
            ),
            (contador != 1)
                ? const Text('Clicks', style: TextStyle(fontSize: 25))
                : const Text('Click', style: TextStyle(fontSize: 25))   
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
            MiBoton(
              icono: Icons.refresh_outlined, 
              onPressed: () {
                contador = 0;
                setState(() {
                });
              }
            ),
            const SizedBox(height: 10),
            MiBoton(
              icono: Icons.plus_one, 
              onPressed: () {
                contador++;
                setState(() {
                });
              }
            ),
            const SizedBox(height: 10),
            MiBoton(
              icono: Icons.exposure_minus_1, 
              onPressed: () {
                if (contador == 0) return; 
                contador--;
                setState(() {
                });
              }
            ),
        ]
      )
    );
  }
}

class MiBoton extends StatelessWidget {
  final IconData icono;
  final VoidCallback? onPressed;

  const new({
    super.key,
    required this.icono,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 10,
      onPressed: onPressed,
      child: Icon(icono)
    
    );
  }
}