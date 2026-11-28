import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tests/widgets/tarjeta_avisos.dart';

void main() {
  testWidgets('La tarjeta muestra el mensaje', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TarjetaAviso(
            mensaje: 'Este es un aviso de prueba',
          ),
        ),
      ),
    );

    expect(find.text('Este es un aviso de prueba'), findsOneWidget);
  });

  testWidgets('Al pulsar la X se ejecuta el callback alCerrar', (tester) async {
    bool cerrado = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TarjetaAviso(
            mensaje: 'Este es un aviso de prueba',
            alCerrar: () {
              cerrado = true;
            },
          ),
        ),
      ),
    );

    expect(cerrado, isTrue);
  });
}