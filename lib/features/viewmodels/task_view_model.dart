import 'package:tareas_app/features/models/task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ViewModel que gestiona el estado y la lógica de negocio de las tareas.
/// Extiende [StateNotifier] y mantiene una lista de [Task].
/// El estado inicial es una lista vacía.
class TaskViewModel extends StateNotifier<List<Task>> {
  /// Inicializa el ViewModel con una lista vacía de tareas.
  TaskViewModel() : super(<Task>[]);

  /// Agrega una nueva tarea con id único basado en timestamp.
  /// Parámetros: [title] - Título de la nueva tarea
  void addTask(String title) {
    state = [
      ...state,
      Task(id: DateTime.now().toString(), title: title, isCompleted: false),
    ];
  }

  /// Alterna el estado de completación de la tarea con el [taskId] dado.
  /// Parámetros: [taskId] - Identificador único de la tarea
  void toggleTask(String taskId) {
    state = state
        .map(
          (task) => task.id == taskId
              ? task.copyWith(isCompleted: !task.isCompleted)
              : task,
        )
        .toList();
  }

  /// Elimina la tarea con el [taskId] especificado de la lista.
  /// Parámetros: [taskId] - Identificador único de la tarea a eliminar
  void removeTask(String taskId) {
    state = state.where((task) => task.id != taskId).toList();
  }
}

/// Proveedor global de Riverpod para acceder al estado y métodos del [TaskViewModel].
/// Usa [ref.watch] para escuchar cambios o [ref.read] para acceder a los métodos.
final taskViewModelProvider = StateNotifierProvider<TaskViewModel, List<Task>>((
  ref,
) {
  return TaskViewModel();
});
