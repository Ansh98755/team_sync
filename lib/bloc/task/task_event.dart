part of 'task_bloc.dart';

abstract class TaskEvent {}
class LoadTasks extends TaskEvent { final String projectId; LoadTasks(this.projectId); }
class CreateTask extends TaskEvent { final Task task; CreateTask(this.task); }
class UpdateTask extends TaskEvent { final Task task; UpdateTask(this.task); }
class DeleteTask extends TaskEvent { final String id; final String projectId; DeleteTask(this.id, this.projectId); }