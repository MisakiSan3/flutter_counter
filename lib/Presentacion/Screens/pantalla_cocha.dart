import 'package:flutter/material.dart';

class PantallaCocha extends StatefulWidget {
  const PantallaCocha({super.key});

  @override
  State<PantallaCocha> createState() => _PantallaCochaState();
}

class _PantallaCochaState extends State<PantallaCocha> {
  int numero = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla de Cocha'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$numero',
              style: TextStyle(
                fontSize: 100,
                color: numero >= 10 ? Colors.green : Colors.black,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BotonCocha(
                  icono: Icons.remove,
                  texto: 'Menos',
                  color: Colors.red,
                  onTap: () {
                    if (numero == 0) return;
                    setState(() {
                      numero--;
                    });
                  },
                ),
                BotonCocha(
                  icono: Icons.add,
                  texto: 'Mas',
                  color: Colors.blue,
                  onTap: () {
                    setState(() {
                      numero++;
                    });
                  },
                ),
                BotonCocha(
                  icono: Icons.exposure_plus_2,
                  texto: '+5',
                  color: Colors.purple,
                  onTap: () {
                    setState(() {
                      numero = numero + 5;
                    });
                  },
                ),
                BotonCocha(
                  icono: Icons.refresh,
                  texto: 'Borrar',
                  color: Colors.grey,
                  onTap: () {
                    setState(() {
                      numero = 0;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BotonCocha extends StatelessWidget {
  final IconData icono;
  final String texto;
  final Color color;
  final VoidCallback onTap;

  const BotonCocha({
    super.key,
    required this.icono,
    required this.texto,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: color,
              child: Icon(icono, color: Colors.white),
            ),
          ),
          const SizedBox(height: 5),
          Text(texto),
        ],
      ),
    );
  }
}
