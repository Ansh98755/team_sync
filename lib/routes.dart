import 'package:flutter/material.dart';
import 'package:team_flutter/view/home_screen.dart';
import 'package:team_flutter/view/login_screen.dart';
import 'package:team_flutter/view/profile_screen.dart';
import 'package:team_flutter/view/project_detail_screen.dart';
import 'package:team_flutter/view/projects_list_screen.dart';
import 'package:team_flutter/view/task_edit_screen.dart';
import 'package:team_flutter/view/splash_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/splash': (context) => const SplashScreen(),
  '/login': (context) => LoginScreen(),
  '/home': (context) => HomeScreen(),
  '/profile': (context) => ProfileScreen(),
  '/projects': (context) => ProjectsListScreen(),
  '/project': (context) => ProjectDetailScreen(),
  '/task_edit': (context) => TaskEditScreen(),
};
