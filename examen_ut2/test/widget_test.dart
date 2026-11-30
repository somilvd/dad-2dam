import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('Comprueba que empieza en 0', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AforoApp())),
    );

    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Comprueba que al pulsar +, el 0 pasa a 1', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AforoApp())),
    );

    await tester.tap(find.text('+'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Comprueba que al pulsar - se resta una persona', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo(inicial: 2))),
    );

    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('-'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Comprueba que en 0, el botón - está desactivado', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo())),
    );
    final boton = tester.widget<TextButton>(find.byKey(const Key('salir')));
    expect(boton.onPressed, isNull);
  });

  testWidgets('restablecer vuelve a cero', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo(inicial: 3))),
    );
    await tester.tap(find.text('Desalojar'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });
}
