import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/comment.dart';
import '../models/activity.dart';

class DBService {
  static Database? _db;

  static Future<void> init() async {
    if (_db != null) return;
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'teamsync.db');
    _db = await openDatabase(path, version: 1, onCreate: _createDB);
  }

  static Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE projects(
        id TEXT PRIMARY KEY,
        name TEXT,
        description TEXT,
        status TEXT,
        dueDate TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE tasks(
        id TEXT PRIMARY KEY,
        projectId TEXT,
        title TEXT,
        description TEXT,
        priority TEXT,
        assigneeId TEXT,
        dueDate TEXT,
        status TEXT,
        completed INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE comments(
        id TEXT PRIMARY KEY,
        taskId TEXT,
        authorId TEXT,
        text TEXT,
        createdAt TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE activities(
        id TEXT PRIMARY KEY,
        text TEXT,
        timestamp TEXT
      )
    ''');
  }

  // Projects
  static Future<void> insertProject(Project p) async {
    final db = _db!;
    await db.insert('projects', p.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Project>> getProjects() async {
    final db = _db!;
    final rows = await db.query('projects', orderBy: 'name');
    return rows.map((r) => Project.fromMap(r)).toList();
  }

  static Future<void> deleteProject(String id) async {
    final db = _db!;
    await db.delete('projects', where: 'id = ?', whereArgs: [id]);
    await db.delete('tasks', where: 'projectId = ?', whereArgs: [id]);
  }

  // Tasks
  static Future<void> insertTask(Task t) async {
    final db = _db!;
    await db.insert('tasks', t.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Task>> getTasks(String projectId) async {
    final db = _db!;
    final rows = await db.query('tasks', where: 'projectId = ?', whereArgs: [projectId], orderBy: 'dueDate');
    return rows.map((r) => Task.fromMap(r)).toList();
  }

  static Future<void> updateTask(Task t) async {
    final db = _db!;
    await db.update('tasks', t.toMap(), where: 'id = ?', whereArgs: [t.id]);
  }

  static Future<void> deleteTask(String id) async {
    final db = _db!;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
    await db.delete('comments', where: 'taskId = ?', whereArgs: [id]);
  }

  // Comments
  static Future<void> insertComment(Comment c) async {
    final db = _db!;
    await db.insert('comments', c.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Comment>> getComments(String taskId) async {
    final db = _db!;
    final rows = await db.query('comments', where: 'taskId = ?', whereArgs: [taskId], orderBy: 'createdAt DESC');
    return rows.map((r) => Comment.fromMap(r)).toList();
  }

  // Activities
  static Future<void> insertActivity(Activity a) async {
    final db = _db!;
    await db.insert('activities', a.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<List<Activity>> getActivities() async {
    final db = _db!;
    final rows = await db.query('activities', orderBy: 'timestamp DESC', limit: 50);
    return rows.map((r) => Activity.fromMap(r)).toList();
  }
}
