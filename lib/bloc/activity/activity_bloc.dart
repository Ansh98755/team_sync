import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../models/activity.dart';
import '../../services/db_service.dart';

part 'activity_event.dart';
part 'activity_state.dart';
class ActivityBloc extends Bloc<ActivityEvent, ActivityState> {
  final _uuid = Uuid();


  ActivityBloc() : super(ActivityInitial()) {
    on<LoadActivities>((e, emit) async {
      final data = await DBService.getActivities();
      emit(ActivityLoadSuccess(data));
    });


    on<AddActivity>((e, emit) async {
      await DBService.insertActivity(e.activity);
      final data = await DBService.getActivities();
      emit(ActivityLoadSuccess(data));
    });
  }
}