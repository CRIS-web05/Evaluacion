import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ===============================
/// APP PRINCIPAL
/// ===============================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskFlow - Gestor de Tareas',
      home: TaskPage(),
    );
  }
}

/// ===============================
/// MODELO DE TAREA
/// ===============================
class Task {
  String titulo;
  bool completada;

  Task({
    required this.titulo,
    this.completada = false,
  });
}

/// ===============================
/// PANTALLA PRINCIPAL (STATEFUL)
/// ===============================
class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final TextEditingController controller = TextEditingController();

  /// Lista donde se almacenan las tareas
  List<Task> tareas = [];

  /// ===============================
  /// AGREGAR TAREA
  /// ===============================
  void agregarTarea() {
    String texto = controller.text.trim();

    // Validación: evitar tareas vacías
    if (texto.isEmpty) return;

    setState(() {
      tareas.add(Task(titulo: texto));
    });

    controller.clear();
  }

  /// ===============================
  /// CAMBIAR ESTADO COMPLETADA
  /// ===============================
  void cambiarEstado(int index) {
    setState(() {
      tareas[index].completada = !tareas[index].completada;
    });
  }

  /// ===============================
  /// ELIMINAR TAREA
  /// ===============================
  void eliminarTarea(int index) {
    setState(() {
      tareas.removeAt(index);
    });
  }

  /// ===============================
  /// UI
  /// ===============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow - Gestor de Tareas'),
        centerTitle: true,
      ),

      /// ---------- CUERPO ----------
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            /// Campo + botón agregar
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Ingrese una nueva tarea',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => agregarTarea(),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: agregarTarea,
                  child: const Text('Agregar'),
                ),
              ],
            ),

            const SizedBox(height: 15),

            /// Lista de tareas
            Expanded(
              child: tareas.isEmpty
                  ? const Center(
                      child: Text(
                        'No hay tareas registradas',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: tareas.length,
                      itemBuilder: (context, index) {
                        final tarea = tareas[index];

                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: tarea.completada,
                              onChanged: (_) => cambiarEstado(index),
                            ),

                            title: Text(
                              tarea.titulo,
                              style: TextStyle(
                                decoration: tarea.completada
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),

                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => eliminarTarea(index),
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
