/// Modelo que representa una tarea individual en la aplicación.
///
/// Esta clase es una entidad fundamental que contiene la información
/// de una tarea, incluyendo su identificador único, título y estado si esta completa o no
/// Implementa el patrón de inmutabilidad para garantizar la integridad de los datos.
class Task {
  /// Identificador único de la tarea.
  ///
  /// Utiliza el timestamp del momento de creación para generar un ID único.
  final String id;

  /// Título o descripción de la tarea.
  final String title;

  /// Indica si la tarea ha sido completada.
  ///
  /// Por defecto, las nuevas tareas se crean como no completadas.
  final bool isCompleted;

  /// Constructor de la clase [Task].
  ///
  /// Requiere [id] y [title]. El parámetro [isCompleted] es opcional
  /// y por defecto se establece en false.
  ///
  /// Parámetros:
  ///   - id: Identificador único de la tarea
  ///   - title: Título o descripción de la tarea
  ///   - isCompleted: Estado de completación (por defecto: false)
  Task({required this.id, required this.title, this.isCompleted = false});

  /// Crea una copia de esta tarea con los campos especificados modificados.
  ///
  /// Este método implementa el patrón "copyWith" que permite crear
  /// una nueva instancia de la tarea manteniendo la inmutabilidad.
  /// Los campos no especificados conservan sus valores originales.
  ///
  /// Retorna una nueva instancia de [Task] con los cambios aplicados.
  ///
  /// Ejemplo:
  /// ```dart
  /// final updatedTask = task.copyWith(isCompleted: true);
  /// ```
  Task copyWith({String? id, String? title, bool? isCompleted}) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
