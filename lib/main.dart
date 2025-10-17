import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:team_flutter/services/db_service.dart';
import 'bloc/activity/activity_bloc.dart';
import 'bloc/auth/auth_bloc.dart';
import 'bloc/comment/comment_bloc.dart';
import 'bloc/project/project_bloc.dart';
import 'bloc/task/task_bloc.dart';
import 'routes.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBService.init();
  // await Firebase.initializeApp();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => ProjectBloc()..add(LoadProjects())),
        BlocProvider(create: (_) => TaskBloc()),
        BlocProvider(create: (_) => CommentBloc()),
        BlocProvider(create: (_) => ActivityBloc()..add(LoadActivities())),
      ],
      child: TeamSyncApp(),
    ),
  );
}


class TeamSyncApp extends StatelessWidget {
  const TeamSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TeamSync',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: appRoutes,
    );
  }
}
