import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.brown),
    home: const PantallaCafe(),
  ),
);

const marron = Color(0xFF5D4037);
const crema = Color(0xFFFBF6F1);

class PantallaCafe extends StatefulWidget {
  const PantallaCafe({super.key});

  @override
  State<PantallaCafe> createState() => _PantallaCafeState();
}

class _PantallaCafeState extends State<PantallaCafe> {
  String ultima = '';
  int bebidas = 0;
  int total = 0; // en céntimos
  String modo = 'Para tomar aquí';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: crema,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.local_cafe, color: marron, size: 32),
                SizedBox(width: 8),
                Text(
                  'Cafetería',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: marron,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ResumenPedido(ultima: ultima, bebidas: bebidas, total: total,),
            const SizedBox(height: 12),
            SelectorTomar(modo: modo, onCambiar: (nuevoModo) {setState(() {
              modo = nuevoModo;
            });  },),
            const SizedBox(height: 20),
            const Text(
              'La carta',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: marron,
              ),
            ),
            const SizedBox(height: 8),
            CartaBebidas(
              onComprar: (nombre,precio) {
                setState(() {
                  total += precio;
                  bebidas++;
                  ultima = nombre;
                });
              },
            ),
            const Spacer(),
            BotonNuevoPedido(
              onResetear: () {
                setState(() {
                  ultima = "";
                  bebidas = 0;
                  total = 0;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ResumenPedido extends StatelessWidget {
  final String ultima;
  final int bebidas;
  final int total;
  const ResumenPedido({super.key, required this.ultima, required this.bebidas, required this.total});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: marron,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Total', style: TextStyle(color: Colors.white70)),
            Text(
              '${(total / 100).toStringAsFixed(2)} €',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ultima.isEmpty
                  ? 'Aún no has pedido nada'
                  : '$bebidas ${bebidas == 1 ? 'bebida' : 'bebidas'} · Última: $ultima',
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class SelectorTomar extends StatelessWidget {
  final String modo;
  final ValueChanged<String> onCambiar;
  const SelectorTomar({super.key, required this.modo, required this.onCambiar});

  @override
  Widget build(BuildContext context) {
    final aqui = modo == 'Para tomar aquí';
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: aqui ? marron : Colors.white,
              foregroundColor: aqui ? Colors.white : marron,
            ),
            onPressed: () {onCambiar("Para tomar aquí");},
            icon: const Icon(Icons.chair),
            label: const Text('Para tomar aquí'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: aqui ? Colors.white : marron,
              foregroundColor: aqui ? marron : Colors.white,
            ),
            onPressed: () {onCambiar("Para llevar");},
            icon: const Icon(Icons.shopping_bag),
            label: const Text('Para llevar'),
          ),
        ),
      ],
    );
  }
}

class CartaBebidas extends StatelessWidget {
  final void Function(String, int) onComprar;
  const CartaBebidas({super.key, required this.onComprar});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.coffee, color: marron),
            title: const Text('Café solo'),
            trailing: const Text('1,20 €'),
            onTap: () {
              onComprar("Café solo",120);
            },
          ),
          ListTile(
            leading: const Icon(Icons.coffee_maker, color: marron),
            title: const Text('Capuchino'),
            trailing: const Text('2,50 €'),
            onTap: () {
              onComprar("Capuchino",250);
            },
          ),
          ListTile(
            leading: const Icon(Icons.emoji_food_beverage, color: marron),
            title: const Text('Chocolate'),
            trailing: const Text('2,00 €'),
            onTap: () {
              onComprar("Chocolate",200);
            },
          ),
        ],
      ),
    );
  }
}

class BotonNuevoPedido extends StatelessWidget {
  final VoidCallback onResetear;
  const BotonNuevoPedido({super.key, required this.onResetear});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onResetear,
      icon: const Icon(Icons.refresh),
      label: const Text('Nuevo pedido'),
    );
  }
}
