
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => BibliotecaProvider(),
      child: const MaterialApp(home: Biblioteca()),
    ),
  );
}

class BibliotecaProvider extends ChangeNotifier {
  int juegosDisponibles = 3;
  int juegosComprados = 0;

  void comprarJuego() {
    if(juegosDisponibles == 0) return;
    juegosDisponibles = juegosDisponibles - 1;
    juegosComprados = juegosComprados + 1;
    notifyListeners();
  }

  void devolverJuego() {
    if(juegosComprados == 0) return;
    juegosDisponibles = juegosDisponibles + 1;
    juegosComprados = juegosComprados - 1;
    notifyListeners();
  }

  void reiniciar() {
    juegosDisponibles = 3;
    juegosComprados = 0;
    notifyListeners();
  }
}

class Biblioteca extends StatelessWidget {
  const Biblioteca({super.key});

  @override
  Widget build(BuildContext context) {

    final juegosDisponibles = context.watch<BibliotecaProvider>().juegosDisponibles;
    final juegosComprados = context.watch<BibliotecaProvider>().juegosComprados;
    return Scaffold(
      appBar: AppBar(title: const Text('🎮 Biblioteca')),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Text(
            'Disponibles: $juegosDisponibles',
            style: TextStyle(fontSize: 24),
          ),

          Text(
            'Comprados: $juegosComprados',
            style: TextStyle(fontSize: 24),
          ),

          const SizedBox(height: 30),

          BotonBiblioteca(
            texto: 'Comprar juego',
          ),

          BotonBiblioteca(
            texto: 'Devolver juego',
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {context.read<BibliotecaProvider>().reiniciar();},
            child: const Text('Reiniciar'),
          ),
        ],
      ),
    );
  }
}

class BotonBiblioteca extends StatelessWidget {
  final String texto;

  const BotonBiblioteca({
    super.key,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            if(texto == 'Comprar juego') {
              context.read<BibliotecaProvider>().comprarJuego();
            } else {
              context.read<BibliotecaProvider>().devolverJuego();
            }
            
          },
          child: Text(texto),
        ),
      ),
    );
  }
}
