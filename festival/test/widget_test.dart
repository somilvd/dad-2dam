import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:festival/main.dart';

void main() {
  testWidgets('Muestra el artista y empieza con 0 entradas',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ContadorEntradas(artista: 'Luna Norte'),
        ),
      ),
    );

    expect(find.text('Luna Norte'), findsOneWidget);
    expect(find.text('Entradas: 0'), findsOneWidget);
    expect(find.text('Máximo alcanzado'), findsNothing);
  });

  testWidgets('Suma y resta entradas correctamente',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ContadorEntradas(artista: 'Luna Norte'),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Entradas: 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('Entradas: 0'), findsOneWidget);
  });

  testWidgets('No supera el máximo de entradas permitido',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ContadorEntradas(
            artista: 'Luna Norte',
            maximo: 2,
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Entradas: 2'), findsOneWidget);
    expect(find.text('Máximo alcanzado'), findsOneWidget);
  });
}
