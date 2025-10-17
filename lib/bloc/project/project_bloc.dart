import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../models/project.dart';
import '../../services/db_service.dart';

part 'project_event.dart';
part 'project_state.dart';
class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  final _uuid = Uuid();


  ProjectBloc() : super(ProjectInitial()) {
    on<LoadProjects>((e, emit) async {
      final data = await DBService.getProjects();
      emit(ProjectLoadSuccess(data));
    });


    on<CreateProject>((e, emit) async {
      final id = _uuid.v4();
      final p = Project(id: id, name: e.name, description: e.description);
      await DBService.insertProject(p);
      final data = await DBService.getProjects();
      emit(ProjectLoadSuccess(data));
    });


    on<RemoveProject>((e, emit) async {
      await DBService.deleteProject(e.id);
      final data = await DBService.getProjects();
      emit(ProjectLoadSuccess(data));
    });
  }
}