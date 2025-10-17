import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/activity/activity_bloc.dart';
import '../bloc/project/project_bloc.dart';
import '../bloc/task/task_bloc.dart';
import '../models/activity.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import 'package:uuid/uuid.dart';

class ProjectDetailScreen extends StatefulWidget {
  @override
  _ProjectDetailScreenState createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  final _uuid = Uuid();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final projectId = ModalRoute.of(context)!.settings.arguments as String;
    context.read<TaskBloc>().add(LoadTasks(projectId));
  }

  @override
  Widget build(BuildContext context) {
    final projectId = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Project Details'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<ProjectBloc, ProjectState>(
              builder: (context, state) {
                if (state is ProjectLoadSuccess) {
                  final projects = state.projects;
                  final project = projects.firstWhere((p) => p.id == projectId);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.name,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal[800],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        project.description,
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Tasks',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  );
                }
                return SizedBox.shrink();
              },
            ),
            Expanded(
              child: BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  if (state is TaskLoadSuccess && state.tasks.isNotEmpty) {
                    final tasks = state.tasks;
                    return ListView.separated(
                      itemCount: tasks.length,
                      separatorBuilder: (_, __) => Divider(),
                      itemBuilder: (c, i) => TaskTile(task: tasks[i]),
                    );
                  }
                  return Center(
                    child: Text(
                      'No tasks available',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                icon: Icon(Icons.add),
                label: Text('Add Task', style: TextStyle(fontSize: 16)),
                onPressed: () {
                  final id = _uuid.v4();
                  final t = Task(id: id, projectId: projectId, title: 'New Task');
                  context.read<TaskBloc>().add(CreateTask(t));
                  context.read<ActivityBloc>().add(AddActivity(Activity(
                    id: _uuid.v4(),
                    text: 'Added task "New Task"',
                    timestamp: DateTime.now().toIso8601String(),
                  )));
                  context.read<TaskBloc>().add(LoadTasks(projectId));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
