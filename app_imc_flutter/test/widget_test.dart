import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_imc_flutter/main.dart';

void main() {
  group('Calculadora IMC', () {
    testWidgets('muestra los elementos principales de la UI', (tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('Calculadora de IMC'), findsOneWidget);
      expect(find.text('Ingresa tu peso y altura para calcular tu IMC.'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Peso (kg)'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Altura (m)'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Calcular IMC'), findsOneWidget);
    });

    testWidgets('no muestra resultado al iniciar', (tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.textContaining('Tu IMC es:'), findsNothing);
      expect(find.textContaining('Categoría:'), findsNothing);
    });

    testWidgets('muestra error si los campos están vacíos', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.text('Los campos no pueden estar vacíos'), findsWidgets);
      expect(find.textContaining('Tu IMC es:'), findsNothing);
    });

    testWidgets('muestra error con texto no numérico', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), 'abc');
      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), 'xyz');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.text('Los campos no pueden estar vacíos'), findsWidgets);
      expect(find.textContaining('Tu IMC es:'), findsNothing);
    });

    testWidgets('muestra error con valores negativos (bloqueados por formatter)', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '-1.7');
      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '-70');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.text('El peso y la altura deben ser valores positivos'), findsWidgets);
      expect(find.textContaining('Tu IMC es:'), findsNothing);
    });

    testWidgets('calcula IMC correctamente — Peso normal', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '70');
      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '1.72');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.textContaining('Tu IMC es:'), findsOneWidget);
      expect(find.textContaining('Categoría: Peso normal'), findsOneWidget);
    });

    testWidgets('calcula IMC correctamente — Bajo peso', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '45');
      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '1.75');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.textContaining('Categoría: Bajo peso'), findsOneWidget);
    });

    testWidgets('calcula IMC correctamente — Sobrepeso', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '85');
      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '1.75');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.textContaining('Categoría: Sobrepeso'), findsOneWidget);
    });

    testWidgets('calcula IMC correctamente — Obesidad', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '120');
      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '1.70');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.textContaining('Categoría: Obesidad'), findsOneWidget);
    });

    testWidgets('rechaza peso fuera de rango (> 500)', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '600');
      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '1.70');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.text('Ingresa un peso entre 1 y 500 kg'), findsOneWidget);
      expect(find.textContaining('Tu IMC es:'), findsNothing);
    });

    testWidgets('rechaza altura fuera de rango (> 3.0)', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Peso (kg)'), '70');
      await tester.enterText(find.widgetWithText(TextFormField, 'Altura (m)'), '5.0');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Calcular IMC'));
      await tester.pump();

      expect(find.text('Ingresa una altura entre 0.5 y 3.0 m'), findsOneWidget);
      expect(find.textContaining('Tu IMC es:'), findsNothing);
    });
  });
}
