import 'package:flutter/material.dart';

void main() => runApp(const HeladeriaApp());

class HeladeriaApp extends StatelessWidget {
  const HeladeriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaHeladeria(),
    );
  }
}

class PantallaHeladeria extends StatefulWidget {
  const PantallaHeladeria({super.key});

  @override
  State<PantallaHeladeria> createState() => _PantallaHeladeriaState();
}

class _PantallaHeladeriaState extends State<PantallaHeladeria> {
  String sabor = 'Fresa';
  int bolas = 1;

  void seleccionar(String nuevoSabor) {
    setState(() {
      sabor = nuevoSabor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6),
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text('Heladería La Orotava'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✏️ Conecta cada hijo con el padre
              CartelSabor(sabor: sabor,),
              SizedBox(height: 24),
              SelectorSabor(onSabor: seleccionar,),
              SizedBox(height: 24),
              ContadorBolas(onSumar: () {
                setState(() {
                  bolas++;
                });
              }, onRestar: () {
                if (bolas < 0) return;
                setState(() {
                  bolas--;
                });
              },),
              SizedBox(height: 32),
              BotonVaciar(onVaciar: () {
                setState(() {
                  bolas = 0;
                });
              },),
            ],
          ),
        ),
      ),
    );
  }
}

// ✏️ Muestra el sabor elegido
class CartelSabor extends StatelessWidget {
  final String sabor;

  const CartelSabor({super.key, required this.sabor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
      ),
      child: Column(
        children: [
          Icon(Icons.icecream, size: 64, color: Colors.pink),
          SizedBox(height: 8),
          Text(
            'Sabor: $sabor',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ✏️ Al pulsar un sabor, el padre tiene que saber cuál se ha elegido
class SelectorSabor extends StatelessWidget {
  final ValueChanged<String> onSabor;
  const SelectorSabor({super.key, required this.onSabor});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        ElevatedButton(onPressed: () {onSabor;}, child: const Text('Fresa')),
        ElevatedButton(onPressed: () {onSabor;}, child: const Text('Chocolate')),
        ElevatedButton(onPressed: () {onSabor;}, child: const Text('Gofio')),
      ],
    );
  }
}

// ✏️ Muestra las bolas y propone al padre una más o una menos
class ContadorBolas extends StatelessWidget {
  final VoidCallback onSumar;
  final VoidCallback onRestar;
  const ContadorBolas({super.key, required this.onSumar, required this.onRestar});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          iconSize: 40,
          color: Colors.pink,
          icon: const Icon(Icons.remove_circle),
          onPressed: onRestar,
        ),
        const SizedBox(width: 12),
        const Text(
          '? bolas',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 12),
        IconButton(
          iconSize: 40,
          color: Colors.pink,
          icon: const Icon(Icons.add_circle),
          onPressed: onSumar,
        ),
      ],
    );
  }
}

// ✏️ Al pulsarlo, avisa al padre de que hay que vaciar la tarrina
class BotonVaciar extends StatelessWidget {
  final VoidCallback onVaciar;
  const BotonVaciar({super.key, required this.onVaciar});



  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onVaciar,
      icon: const Icon(Icons.delete_outline),
      label: const Text('Vaciar tarrina'),
    );
  }
}
