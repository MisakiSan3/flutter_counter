import 'package:flutter/material.dart';

class PantallaLeonardo extends StatefulWidget {
  const PantallaLeonardo({super.key});

  @override
  State<PantallaLeonardo> createState() => _PantallaLeonardoState();
}

class _PantallaLeonardoState extends State<PantallaLeonardo> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla de Leonardo'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Contador',
              style: TextStyle(fontSize: 25),
            ),
            const SizedBox(height: 20),
            Text(
              '$contador',
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BotonLeonardo(
                  texto: 'Disminuir',
                  icono: Icons.remove,
                  color: Colors.red,
                  onPressed: () {},
                ),
                BotonLeonardo(
                  texto: 'Aumentar',
                  icono: Icons.add,
                  color: Colors.green,
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 15),
            BotonLeonardo(
              texto: 'Reiniciar',
              icono: Icons.refresh,
              color: Colors.blueGrey,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class BotonLeonardo extends StatelessWidget {
  final String texto;
  final IconData icono;
  final Color color;
  final VoidCallback onPressed;

  const BotonLeonardo({
    super.key,
    required this.texto,
    required this.icono,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icono),
        label: Text(texto),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}