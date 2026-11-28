import 'package:flutter/material.dart';

class PantallaMateo extends StatefulWidget {
  const PantallaMateo({super.key});

  @override
  State<PantallaMateo> createState() => _PantallaMateoState();
}

class _PantallaMateoState extends State<PantallaMateo> {
  int contador = 0;

  void _sumar() {
    setState(() {
      contador++;
    });
  }

  void _restar() {
    if (contador == 0) return; 
    setState(() {
      contador--;
    });
  }

  void _reiniciar() {
    setState(() {
      contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla de Mateo'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style: const TextStyle(fontSize: 120, fontWeight: FontWeight.w100),
            ),
            Text(
              contador == 1 ? 'Click' : 'Clicks', 
              style: const TextStyle(fontSize: 25),
            ),
            const SizedBox(height: 30),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BotonMateo(
                  icono: Icons.remove,
                  texto: 'Restar',
                  onPressed: _restar,
                ),
                const SizedBox(width: 10),
                BotonMateo(
                  icono: Icons.refresh,
                  texto: 'Reiniciar',
                  onPressed: _reiniciar,
                ),
                const SizedBox(width: 10),
                BotonMateo(
                  icono: Icons.add,
                  texto: 'Sumar',
                  onPressed: _sumar,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class BotonMateo extends StatelessWidget {
  final IconData icono;
  final String texto;
  final VoidCallback? onPressed;

  const BotonMateo({
    super.key,
    required this.icono,
    required this.texto,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icono),
      label: Text(texto),
    );
  }
}