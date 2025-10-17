import 'package:flutter/material.dart';
import '../models/task.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task/task_bloc.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  TaskTile({required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(task.title),
        subtitle: Text('${task.priority} • ${task.status}'),
        trailing: Checkbox(value: task.completed, onChanged: (v) {
          final updated = Task(id: task.id, projectId: task.projectId, title: task.title, description: task.description, priority: task.priority, assigneeId: task.assigneeId, dueDate: task.dueDate, status: task.status, completed: v ?? false);
          context.read<TaskBloc>().add(UpdateTask(updated));
        }),
        onTap: () => Navigator.pushNamed(context, '/task_edit', arguments: {'projectId': task.projectId, 'taskId': task.id}),
      ),
    );
  }
}