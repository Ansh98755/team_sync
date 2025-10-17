import 'package:flutter/material.dart';
import 'projects_list_screen.dart';
import 'profile_screen.dart';
import '../widgets/comment_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/activity/activity_bloc.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('TeamSync'),
          backgroundColor: Colors.teal,
          elevation: 2,
          bottom: TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.folder), text: 'Projects'),
              Tab(icon: Icon(Icons.feed), text: 'Activity'),
              Tab(icon: Icon(Icons.person), text: 'Profile'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ProjectsListScreen(),
            ActivityTab(),
            ProfileScreen(),
          ],
        ),
      ),
    );
  }
}

class ActivityTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: BlocBuilder<ActivityBloc, ActivityState>(
        builder: (context, state) {
          if (state is ActivityLoadSuccess && state.activities.isNotEmpty) {
            final items = state.activities;
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => Divider(),
              itemBuilder: (c, i) => ListTile(
                leading: Icon(Icons.check_circle_outline, color: Colors.teal),
                title: Text(items[i].text),
                subtitle: Text(items[i].timestamp),
              ),
            );
          }
          return Center(
            child: Text(
              'No activities yet',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          );
        },
      ),
    );
  }
}
