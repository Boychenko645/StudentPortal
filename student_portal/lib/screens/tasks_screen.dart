import 'package:flutter/material.dart';
import '../data/tasks_data.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final List<Map<String, dynamic>> _tasks = globalTasksList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Дедлайни (Tasks)"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: task['isDone'] ? Colors.grey.shade200 : Colors.white,

            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: task['isDone'] ? Colors.green : Colors.indigo,
                child: Icon(
                  task['isDone'] ? Icons.check : Icons.assignment,
                  color: Colors.white,
                ),
              ),

              title: Text(
                task['title'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  decoration: task['isDone']
                      ? TextDecoration.lineThrough
                      : null,
                  color: task['isDone'] ? Colors.grey : Colors.black,
                ),
              ),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task['task'], style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 12,
                        color: Colors.redAccent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "Дедлайн: ${task['deadline']}",
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              trailing: Checkbox(
                value: task['isDone'],
                activeColor: Colors.green,
                onChanged: (bool? value) {
                  setState(() {
                    _tasks[index]['isDone'] = value;
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
