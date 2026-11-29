import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: Tienda()));
}

class TarjetaAccesorio extends StatelessWidget {
  final String nombre;
  final int precio;
  final bool Function(int) onComprar;

  const TarjetaAccesorio({
    super.key,
    required this.nombre,
    required this.precio, required this.onComprar,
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
            ElevatedButton(
              onPressed: () {
                bool resultado = onComprar(precio);
                if(resultado) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Compra realizada')));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Saldo Insuficiente')));
                }
              } ,
              child: const Text('Comprar'),
            ),
          ],
        ),
      ),
    );
  }
}

class Tienda extends StatefulWidget {
  const Tienda({super.key});

  @override
  State<Tienda> createState() => _TiendaState();
}

class _TiendaState extends State<Tienda> {
  int saldo = 100;

  bool comprar(int precio) {
    if(saldo < precio) return false;
    setState(() {
      saldo -= precio;
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🛒 Tienda de accesorios')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Saldo: $saldo €',
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 20),

          TarjetaAccesorio(nombre: 'Teclado', precio: 45, onComprar: comprar),
          TarjetaAccesorio(nombre: 'Ratón', precio: 25, onComprar: comprar),
          TarjetaAccesorio(nombre: 'Auriculares', precio: 60, onComprar: comprar),
          TarjetaAccesorio(nombre: 'Monitor', precio: 150, onComprar: comprar),
        ],
      ),
    );
  }
}
