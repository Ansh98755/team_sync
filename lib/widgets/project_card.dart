import 'package:flutter/material.dart';
import '../models/project.dart';
import '../bloc/project/project_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  ProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(project.name),
        subtitle: Text(project.status + (project.dueDate != null ? ' • Due ${project.dueDate}' : '')),
        onTap: () => Navigator.pushNamed(context, '/project', arguments: project.id),
        trailing: IconButton(icon: Icon(Icons.delete), onPressed: () { context.read<ProjectBloc>().add(RemoveProject(project.id)); }),
      ),
    );
  }
}