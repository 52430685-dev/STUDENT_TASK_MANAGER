import 'package:flutter/material.dart';

import '../models/task.dart';

class TaskDetailsScreen extends StatefulWidget {
  final Task task;

  const TaskDetailsScreen({super.key, required this.task});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  void deleteTask() {
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Task Title',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 8),

            Text(
              task.title,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            const Text(
              'Description',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 8),

            Text(
              task.description.isEmpty
                  ? 'No description provided.'
                  : task.description,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            const Text(
              'Due Date',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 8),

            Text(
              '${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Task Completed'),
              value: task.isCompleted,
              onChanged: (value) {
                setState(() {
                  task.isCompleted = value;
                });
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: deleteTask,
                icon: const Icon(Icons.delete),
                label: const Text('Delete Task'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
