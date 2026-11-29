
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: TiendaVideojuegos()));
}

class TarjetaProducto extends StatelessWidget {
  final String nombre;
  final int precio;
  final VoidCallback onComprar;

  const TarjetaProducto({
    super.key, required this.nombre, required this.precio, required this.onComprar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(nombre, style: const TextStyle(fontSize: 20)),
            Text('$precio €'),
            ElevatedButton(onPressed: onComprar, child: Text('Comprar'))
          ],
        ),
      ),
    );
  }
}

class TiendaVideojuegos extends StatefulWidget {
  const TiendaVideojuegos({super.key});

  @override
  State<TiendaVideojuegos> createState() => _TiendaVideojuegosState();
}

class _TiendaVideojuegosState extends State<TiendaVideojuegos> {
  int saldo = 50;

  void Comprar(int precio) {
    if(saldo < precio) return;
    setState(() {
      saldo -= precio;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🎮 Tienda de videojuegos')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Saldo disponible: $saldo €',
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 20),

          TarjetaProducto(
            nombre: 'Minecraft',
            precio: 25,
            onComprar: () {Comprar(25);},
          ),

          TarjetaProducto(
            nombre: 'FIFA',
            precio: 30,
            onComprar: () {Comprar(30);},
          ),

          TarjetaProducto(
            nombre: 'Mario Kart',
            precio: 40,
            onComprar: () {Comprar(40);},
          ),
        ],
      ),
    );
  }
}
