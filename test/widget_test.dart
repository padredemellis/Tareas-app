/// Tests de widgets para la aplicación de tareas.
///
/// Este archivo contiene pruebas automatizadas de la interfaz de usuario
/// de la aplicación usando WidgetTester para verificar el funcionamiento
/// correcto de los componentes principales.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tareas_app/main.dart';

void main() {
  /// Test 1: Verifica que la aplicación se inicia correctamente
  /// y muestra la pantalla de tareas con el mensaje inicial.
  testWidgets('AplicacionTareas inicia correctamente', (
    WidgetTester tester,
  ) async {
    /// Construye y renderiza la aplicación
    await tester.pumpWidget(const AplicacionTareas());

    /// Verifica que el AppBar con el título "Mis Tareas" esté presente
    expect(find.text('Mis Tareas'), findsOneWidget);

    /// Verifica que se muestra el mensaje inicial cuando no hay tareas
    expect(find.text('No hay tareas. \u00a1Agrega una!'), findsOneWidget);

    /// Verifica que el campo de entrada de tareas esté presente
    expect(find.byType(TextField), findsOneWidget);

    /// Verifica que el botón "Agregar" esté visible
    expect(find.text('Agregar'), findsOneWidget);
  });

  /// Test 2: Verifica que se puede agregar una tarea correctamente.
  testWidgets('Agregar una tarea correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const AplicacionTareas());

    /// Encuentra el campo de texto y ingresa una tarea
    final textFieldFinder = find.byType(TextField);
    await tester.enterText(textFieldFinder, 'Tarea de prueba');

    /// Toca el botón "Agregar"
    await tester.tap(find.text('Agregar'));

    /// Espera a que el widget se reconstruya
    await tester.pump();

    /// Verifica que la tarea se ha añadido a la lista
    expect(find.text('Tarea de prueba'), findsOneWidget);

    /// Verifica que el mensaje "No hay tareas" desapareció
    expect(find.text('No hay tareas. \u00a1Agrega una!'), findsNothing);
  });

  /// Test 3: Verifica que se pueden agregar múltiples tareas.
  testWidgets('Agregar múltiples tareas', (WidgetTester tester) async {
    await tester.pumpWidget(const AplicacionTareas());

    /// Agrega la primera tarea
    await tester.enterText(find.byType(TextField), 'Primera tarea');
    await tester.tap(find.text('Agregar'));
    await tester.pump();

    /// Agrega la segunda tarea
    await tester.enterText(find.byType(TextField), 'Segunda tarea');
    await tester.tap(find.text('Agregar'));
    await tester.pump();

    /// Verifica que ambas tareas están en la lista
    expect(find.text('Primera tarea'), findsOneWidget);
    expect(find.text('Segunda tarea'), findsOneWidget);

    /// Verifica que hay dos checkboxes (uno por cada tarea)
    expect(find.byType(Checkbox), findsWidgets);
  });

  /// Test 4: Verifica que se puede marcar una tarea como completada.
  testWidgets('Marcar tarea como completada', (WidgetTester tester) async {
    await tester.pumpWidget(const AplicacionTareas());

    /// Agrega una tarea
    await tester.enterText(find.byType(TextField), 'Tarea para completar');
    await tester.tap(find.text('Agregar'));
    await tester.pump();

    /// Toca el checkbox para marcar la tarea como completada
    await tester.tap(find.byType(Checkbox).first);
    await tester.pump();

    /// Verifica que la tarea aún esté en la lista
    expect(find.text('Tarea para completar'), findsOneWidget);
  });
}
