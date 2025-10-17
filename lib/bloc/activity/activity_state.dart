part of 'activity_bloc.dart';
abstract class ActivityState extends Equatable { @override List<Object?> get props => []; }
class ActivityInitial extends ActivityState {}
class ActivityLoadSuccess extends ActivityState { final List<Activity> activities; ActivityLoadSuccess(this.activities); @override List<Object?> get props => [activities]; }