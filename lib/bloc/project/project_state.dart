part of 'project_bloc.dart';
abstract class ProjectState extends Equatable {
  @override
  List<Object?> get props => [];
}
class ProjectInitial extends ProjectState {}
class ProjectLoadSuccess extends ProjectState {
  final List<Project> projects;
  ProjectLoadSuccess(this.projects);
  @override
  List<Object?> get props => [projects];
}