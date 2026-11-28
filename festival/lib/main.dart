import 'package:flutter/material.dart';

class ContadorEntradas extends StatefulWidget {
  final String artista;
  final int maximo;

  const ContadorEntradas({super.key, required this.artista, this.maximo = 4});

  @override
  State<ContadorEntradas> createState() => _ContadorEntradasState();
}

class _ContadorEntradasState extends State<ContadorEntradas> {
  int cantidad = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(widget.artista),
        Text('Entradas: $cantidad'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: cantidad > 0 ? () => setState(() => cantidad--) : null,
            ),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed:
                  cantidad < widget.maximo ? () => setState(() => cantidad++) : null,
            ),
          ],
        ),
        if (cantidad == widget.maximo) const Text('Máximo alcanzado'),
      ],
    );
  }
}