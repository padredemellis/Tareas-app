import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tareas_app/features/views/task_list_screen.dart';

/// Punto de entrada principal de la aplicación.
/// Inicializa el contenedor de Riverpod y ejecuta la aplicación.
void main() {
  runApp(const ProviderScope(child: AplicacionTareas()));
}

/// Widget raíz de la aplicación que define la configuración general.
///
/// Esta clase configura la aplicación Material con el tema y la pantalla inicial.
/// Extiende StatelessWidget ya que no requiere estado mutable.
class AplicacionTareas extends StatelessWidget {
  /// Constructor de la clase [AplicacionTareas].
  const AplicacionTareas({super.key});

  /// Construye el árbol de widgets de la aplicación.
  ///
  /// Retorna un [MaterialApp] configurado con la pantalla inicial [TaskListScreen].
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplicacion de Tareas',
      home: const TaskListScreen(),
    );
  }
}
