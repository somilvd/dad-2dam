import 'dart:math'; // Random: números al azar

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context) => NotificadorSombrero(), child: SombreroApp(),));
}

class NotificadorSombrero extends ChangeNotifier {
  final List<String> casas = [
    'Gryffindor',
    'Hufflepuff',
    'Ravenclaw',
    'Slytherin',
  ];

  String ultimaCasa = '¿?';

  Map<String, int> contadores = {
    'Gryffindor': 0,
    'Hufflepuff': 0,
    'Ravenclaw': 0,
    'Slytherin': 0,
  };

  void seleccionar() {
    ultimaCasa = casas[Random().nextInt(4)];
    contadores[ultimaCasa] = contadores[ultimaCasa]! + 1;
    notifyListeners();
  }

  void reiniciar() {
    ultimaCasa = '¿?';

    for (final casa in casas) {
      contadores[casa] = 0;
    }

    notifyListeners();
  }
}

class SombreroApp extends StatelessWidget {
  const SombreroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.brown, useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(title: const Text('🎩 El sombrero seleccionador')),
        body: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              ResultadoSombrero(),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [BotonSeleccionar(), SizedBox(width: 12), BotonReiniciar()],
              ),
              SizedBox(height: 20),
              RecuentoCasas(),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultadoSombrero extends StatelessWidget {
  const ResultadoSombrero({super.key});

  @override
  Widget build(BuildContext context) {
     final ultimaCasa = context.watch<NotificadorSombrero>().ultimaCasa;
    return Column(
      children: [
        const Text('🎩', style: TextStyle(fontSize: 72)),
        Text(ultimaCasa, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
      ],
    );
  }
}


class RecuentoCasas extends StatelessWidget {
  const RecuentoCasas({super.key});

  @override
  Widget build(BuildContext context) {
    final notificador = context.watch<NotificadorSombrero>();
    return Card(
      child: Column(
        children: [
          for (final casa in notificador.casas)
            ListTile(
              leading: const Icon(Icons.shield),
              title: Text(casa),
              trailing: Text('${notificador.contadores[casa]}', style: TextStyle(fontSize: 20)),
            ),
        ],
      ),
    );
  }
}

class BotonSeleccionar extends StatelessWidget {
  const BotonSeleccionar({super.key});

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: context.read<NotificadorSombrero>().seleccionar,
      icon: const Icon(Icons.auto_awesome),
      label: const Text('Seleccionar'),
    );
  }
}

class BotonReiniciar extends StatelessWidget {
  const BotonReiniciar({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: context.read<NotificadorSombrero>().reiniciar,
      child: const Text('Reiniciar'),
    );
  }
}
