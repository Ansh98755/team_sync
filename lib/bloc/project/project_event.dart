part of 'project_bloc.dart';
abstract class ProjectEvent {}
class LoadProjects extends ProjectEvent {}
class CreateProject extends ProjectEvent {
  final String name;
  final String description;
  CreateProject(this.name, this.description);
}
class RemoveProject extends ProjectEvent {
  final String id;
  RemoveProject(this.id);
}