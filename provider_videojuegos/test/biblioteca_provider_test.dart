import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../lib/main.dart';

void main() {
  testWidgets('Mostrar valores iniciales', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => BibliotecaProvider(),
        child: const MaterialApp(home: Biblioteca()),
      ),
    );

    expect(find.text('Disponibles: 3'), findsOneWidget);
    expect(find.text('Comprados: 0'), findsOneWidget);
  });

  testWidgets('Comprar un juego', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => BibliotecaProvider(),
        child: const MaterialApp(home: Biblioteca()),
      ),
    );

    await tester.tap(find.text('Comprar juego'));
    await tester.pump();

    expect(find.text('Disponibles: 2'), findsOneWidget);
    expect(find.text('Comprados: 1'), findsOneWidget);
  });

  testWidgets('Devolver un juego', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => BibliotecaProvider(),
        child: const MaterialApp(home: Biblioteca()),
      ),
    );

    await tester.tap(find.text('Comprar juego'));
    await tester.tap(find.text('Devolver juego'));
    await tester.pump();

    expect(find.text('Disponibles: 3'), findsOneWidget);
    expect(find.text('Comprados: 0'), findsOneWidget);
  });

  testWidgets('Reiniciar biblioteca', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: ((context) => BibliotecaProvider()),
        child: const MaterialApp(home: Biblioteca()),
      ),
    );

    await tester.tap(find.text('Comprar juego'));
    await tester.tap(find.text('Comprar juego'));
    await tester.tap(find.text('Reiniciar'));

    expect(find.text('Disponibles: 3'), findsOneWidget);
    expect(find.text('Comprados: 0'), findsOneWidget);
  });
}
