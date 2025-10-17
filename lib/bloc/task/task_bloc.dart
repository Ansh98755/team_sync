import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/task.dart';
import '../../services/db_service.dart';

part 'task_event.dart';
part 'task_state.dart';
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<LoadTasks>((e, emit) async {
      final data = await DBService.getTasks(e.projectId);
      emit(TaskLoadSuccess(data));
    });


    on<CreateTask>((e, emit) async {
      await DBService.insertTask(e.task);
      final data = await DBService.getTasks(e.task.projectId);
      emit(TaskLoadSuccess(data));
    });


    on<UpdateTask>((e, emit) async {
      await DBService.updateTask(e.task);
      final data = await DBService.getTasks(e.task.projectId);
      emit(TaskLoadSuccess(data));
    });


    on<DeleteTask>((e, emit) async {
      await DBService.deleteTask(e.id);
      final data = await DBService.getTasks(e.projectId);
      emit(TaskLoadSuccess(data));
    });
  }
}