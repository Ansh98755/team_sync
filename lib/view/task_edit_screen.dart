import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task/task_bloc.dart';
import '../bloc/comment/comment_bloc.dart';
import '../bloc/activity/activity_bloc.dart';
import '../models/activity.dart';
import '../models/task.dart';
import '../models/comment.dart';
import 'package:uuid/uuid.dart';

class TaskEditScreen extends StatefulWidget {
  @override
  _TaskEditScreenState createState() => _TaskEditScreenState();
}

class _TaskEditScreenState extends State<TaskEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = Uuid();
  String? _title;
  String? _desc;
  final _commentCtrl = TextEditingController();
  @override
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      final projectId = args['projectId'] as String;
      final taskId = args['taskId'] as String;

      // Load all tasks for this project
      context.read<TaskBloc>().add(LoadTasks(projectId));

      // Load comments for this specific task
      context.read<CommentBloc>().add(LoadComments(taskId));
    });
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final projectId = args['projectId'] as String;
    final taskId = args['taskId'] as String;

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Task'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                Task? task;
                if (state is TaskLoadSuccess) {
                  task = state.tasks.firstWhere((t) => t.id == taskId,
                      orElse: () => Task(id: taskId, projectId: projectId, title: ''));
                }

                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        initialValue: task?.title ?? '',
                        decoration: InputDecoration(
                          labelText: 'Title',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (v) => _title = v,
                      ),
                      SizedBox(height: 12),
                      TextFormField(
                        initialValue: task?.description ?? '',
                        decoration: InputDecoration(
                          labelText: 'Description',
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (v) => _desc = v,
                      ),
                      SizedBox(height: 12),
                      ElevatedButton.icon(
                        icon: Icon(Icons.save),
                        label: Text('Save'),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {
                          _formKey.currentState?.save();
                          final updated = Task(
                            id: taskId,
                            projectId: projectId,
                            title: _title ?? task!.title,
                            description: _desc ?? task!.description,
                            priority: task!.priority,
                            assigneeId: task!.assigneeId,
                            dueDate: task!.dueDate,
                            status: task!.status,
                            completed: task!.completed,
                          );
                          context.read<TaskBloc>().add(UpdateTask(updated));
                          context.read<ActivityBloc>().add(AddActivity(Activity(
                              id: _uuid.v4(),
                              text: 'Updated task ${updated.title}',
                              timestamp: DateTime.now().toIso8601String())));
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 20),
            Text('Comments', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 8),
            Expanded(
              child: BlocBuilder<CommentBloc, CommentState>(
                builder: (context, state) {
                  if (state is CommentLoadSuccess) {
                    final comments = state.comments;
                    if (comments.isEmpty) return Center(child: Text('No comments yet'));
                    return ListView.separated(
                      itemCount: comments.length,
                      separatorBuilder: (_, __) => SizedBox(height: 6),
                      itemBuilder: (c, i) => Card(
                        elevation: 1,
                        child: ListTile(
                          title: Text(comments[i].text),
                          subtitle: Text('By: ${comments[i].authorId}'),
                        ),
                      ),
                    );
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentCtrl,
                    decoration: InputDecoration(
                      hintText: 'Add comment',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    backgroundColor: Colors.teal,
                  ),
                  onPressed: () {
                    final text = _commentCtrl.text.trim();
                    if (text.isEmpty) return;
                    final comment = Comment(
                        id: _uuid.v4(),
                        taskId: taskId,
                        authorId: 'local',
                        text: text,
                        createdAt: DateTime.now().toIso8601String());
                    context.read<CommentBloc>().add(AddComment(comment));
                    context.read<ActivityBloc>().add(AddActivity(Activity(
                        id: _uuid.v4(),
                        text: 'Added comment on task',
                        timestamp: DateTime.now().toIso8601String())));
                    _commentCtrl.clear();
                  },
                  child: Icon(Icons.send),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
