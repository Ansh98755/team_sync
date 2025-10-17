part of 'activity_bloc.dart';
abstract class ActivityEvent {}
class LoadActivities extends ActivityEvent {}
class AddActivity extends ActivityEvent { final Activity activity; AddActivity(this.activity); }