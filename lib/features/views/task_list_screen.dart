import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:tareas_app/features/viewmodels/task_view_model.dart';
import 'package:tareas_app/features/models/task.dart';

/// Pantalla principal que muestra la lista de tareas del usuario.
/// Integra Riverpod para gestionar el estado global de tareas.
class TaskListScreen extends ConsumerStatefulWidget {
  /// Constructor de [TaskListScreen].
  const TaskListScreen({super.key});

  @override
  ConsumerState<TaskListScreen> createState() => _TaskListScreenState();
}

/// Estado de [TaskListScreen] que maneja la lógica de UI.
class _TaskListScreenState extends ConsumerState<TaskListScreen>
    with TickerProviderStateMixin {
  /// Controlador de texto para ingresar nuevas tareas.
  final TextEditingController _controller = TextEditingController();

  /// Controlador de animación para las naves.
  AnimationController? _shipAnimationController;

  /// Colores Neon Synthwave
  static const Color darkBg = Color(0xFF0a0e27);
  static const Color neonPink = Color(0xFFFF006E);
  static const Color neonCyan = Color(0xFF00F0FF);
  static const Color neonPurple = Color(0xFF9D4EDD);
  static const Color neonYellow = Color(0xFFFFBE0B);

  @override
  void initState() {
    super.initState();
    _shipAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
  }

  /// Libera recursos del controlador al destruir el widget.
  @override
  void dispose() {
    _controller.dispose();
    _shipAnimationController?.dispose();
    super.dispose();
  }

  /// Construye la interfaz de la pantalla de tareas.
  @override
  Widget build(BuildContext context) {
    final List<Task> tasks = ref.watch(taskViewModelProvider);
    final completedCount = tasks.where((t) => t.isCompleted).length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: darkBg),
        child: Column(
          children: [
            /// AppBar personalizado Neon Ultra Vistoso
            Container(
              decoration: BoxDecoration(
                color: darkBg,
                border: Border(bottom: BorderSide(color: neonCyan, width: 3)),
                boxShadow: [
                  BoxShadow(
                    color: neonCyan.withOpacity(0.8),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                  BoxShadow(
                    color: neonPink.withOpacity(0.4),
                    blurRadius: 15,
                    spreadRadius: 1,
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(16, 40, 16, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 40,
                        decoration: BoxDecoration(
                          color: neonPink,
                          boxShadow: [
                            BoxShadow(
                              color: neonPink.withOpacity(0.8),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '▶ MIS TAREAS ◀',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: neonCyan,
                                letterSpacing: 4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: neonYellow, width: 2),
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: neonYellow.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Text(
                      '$completedCount/${tasks.length} completadas',
                      style: const TextStyle(
                        fontSize: 13,
                        color: neonYellow,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Sección de entrada de nuevas tareas
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    style: const TextStyle(color: neonCyan),
                    decoration: InputDecoration(
                      hintText: 'Agrega una nueva tarea...',
                      hintStyle: TextStyle(color: neonPurple.withOpacity(0.6)),
                      filled: true,
                      fillColor: const Color(0xFF1a1f3a),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: neonPurple,
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: neonPurple,
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: neonCyan, width: 2),
                      ),
                      prefixIcon: const Icon(Icons.add_circle, color: neonPink),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final String title = _controller.text.trim();
                        if (title.isNotEmpty) {
                          ref
                              .read(taskViewModelProvider.notifier)
                              .addTask(title);
                          _controller.clear();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neonPink,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        elevation: 0,
                        shadowColor: neonCyan.withOpacity(0.8),
                      ),
                      child: AnimatedBuilder(
                        animation: _shipAnimationController!,
                        builder: (context, child) {
                          final offset = Tween<double>(
                            begin: -15,
                            end: 15,
                          ).evaluate(_shipAnimationController!);
                          return Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: neonCyan.withOpacity(0.6),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                ),
                                BoxShadow(
                                  color: neonYellow.withOpacity(0.3),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Transform.translate(
                                  offset: Offset(offset, 0),
                                  child: const Text(
                                    '🚀',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'AGREGAR',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: neonCyan,
                                    letterSpacing: 3,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Transform.translate(
                                  offset: Offset(-offset, 0),
                                  child: const Text(
                                    '🚀',
                                    style: TextStyle(fontSize: 20),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Sección de lista de tareas
            Expanded(
              child: tasks.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox,
                            size: 60,
                            color: neonPurple.withOpacity(0.6),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'NO HAY TAREAS',
                            style: TextStyle(
                              fontSize: 18,
                              color: neonCyan,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            '¡Agrega una para empezar!',
                            style: TextStyle(
                              fontSize: 14,
                              color: neonPink.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final Task task = tasks[index];

                        return Dismissible(
                          key: Key(task.id),
                          onDismissed: (direction) {
                            ref
                                .read(taskViewModelProvider.notifier)
                                .removeTask(task.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('Tarea eliminada'),
                                duration: const Duration(seconds: 2),
                                backgroundColor: neonPink,
                              ),
                            );
                          },
                          background: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: neonPink,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(Icons.delete, color: darkBg),
                          ),
                          child: Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            elevation: 0,
                            color: Colors.transparent,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: const Color(0xFF1a1f3a),
                                border: Border.all(
                                  color: task.isCompleted
                                      ? neonCyan.withOpacity(0.5)
                                      : neonPurple,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: task.isCompleted
                                        ? neonCyan.withOpacity(0.3)
                                        : neonPurple.withOpacity(0.3),
                                    blurRadius: 8,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(12),
                                leading: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: task.isCompleted
                                        ? neonCyan
                                        : neonPurple,
                                    boxShadow: [
                                      BoxShadow(
                                        color: task.isCompleted
                                            ? neonCyan.withOpacity(0.6)
                                            : neonPurple.withOpacity(0.6),
                                        blurRadius: 10,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: Checkbox(
                                    value: task.isCompleted,
                                    onChanged: (_) {
                                      ref
                                          .read(taskViewModelProvider.notifier)
                                          .toggleTask(task.id);
                                    },
                                    fillColor: MaterialStateProperty.all(
                                      task.isCompleted
                                          ? neonCyan
                                          : Colors.transparent,
                                    ),
                                    checkColor: darkBg,
                                  ),
                                ),
                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    decoration: task.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: task.isCompleted
                                        ? neonCyan.withOpacity(0.6)
                                        : neonYellow,
                                    decorationColor: neonCyan,
                                  ),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: neonPink,
                                  ),
                                  onPressed: () {
                                    ref
                                        .read(taskViewModelProvider.notifier)
                                        .removeTask(task.id);
                                  },
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
