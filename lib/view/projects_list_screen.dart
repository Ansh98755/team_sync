import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/activity/activity_bloc.dart';
import '../bloc/project/project_bloc.dart';
import '../models/activity.dart';
import '../widgets/project_card.dart';
import 'package:uuid/uuid.dart';


class ProjectsListScreen extends StatefulWidget {
  @override
  _ProjectsListScreenState createState() => _ProjectsListScreenState();
}


class _ProjectsListScreenState extends State<ProjectsListScreen> {
  final _uuid = Uuid();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<ProjectBloc, ProjectState>(builder: (context, state) {
          if (state is ProjectLoadSuccess) {
            final projects = state.projects;
            return ListView(
              children: [
                for (var p in projects) ProjectCard(project: p),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
// quick create dialog
                    final nameCtrl = TextEditingController(text: 'New Project');
                    final descCtrl = TextEditingController();
                    final res = await showDialog<bool>(context: context, builder: (ctx) {
                      return AlertDialog(
                        title: Text('Create Project'),
                        content: Column(mainAxisSize: MainAxisSize.min, children: [
                          TextField(controller: nameCtrl, decoration: InputDecoration(labelText: 'Name')),
                          TextField(controller: descCtrl, decoration: InputDecoration(labelText: 'Description')),
                        ]),
                        actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Cancel')), TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Create'))],
                      );
                    });
                    if (res == true) {
                      context.read<ProjectBloc>().add(CreateProject(nameCtrl.text.trim(), descCtrl.text.trim()));
// log activity
                      final activityText = 'Created project: ${nameCtrl.text.trim()}';
                      final id = _uuid.v4();
                      context.read<ActivityBloc>().add(AddActivity(Activity(id: id, text: activityText, timestamp: DateTime.now().toIso8601String())));
                    }
                  },
                  child: Text('Create Project'),
                ),
              ],
            );
          }
          return Center(child: CircularProgressIndicator());
        }),
      ),
    );
  }
}