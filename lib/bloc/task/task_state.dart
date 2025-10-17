part of 'task_bloc.dart';
abstract class TaskState extends Equatable { @override List<Object?> get props => []; }
class TaskInitial extends TaskState {}
class TaskLoadSuccess extends TaskState { final List<Task> tasks; TaskLoadSuccess(this.tasks); @override List<Object?> get props => [tasks]; }