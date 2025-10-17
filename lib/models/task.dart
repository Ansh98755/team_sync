class Task {
  final String id;
  final String projectId;
  final String title;
  final String description;
  final String priority; // Low/Medium/High
  final String? assigneeId;
  final String? dueDate;
  final String status; // Todo/In Progress/Done
  final bool completed;


  Task({required this.id, required this.projectId, required this.title, this.description = '', this.priority = 'Medium', this.assigneeId, this.dueDate, this.status = 'Todo', this.completed = false});


  Map<String, dynamic> toMap() => {
    'id': id,
    'projectId': projectId,
    'title': title,
    'description': description,
    'priority': priority,
    'assigneeId': assigneeId,
    'dueDate': dueDate,
    'status': status,
    'completed': completed ? 1 : 0,
  };


  static Task fromMap(Map<String, dynamic> m) => Task(
    id: m['id'],
    projectId: m['projectId'],
    title: m['title'] ?? '',
    description: m['description'] ?? '',
    priority: m['priority'] ?? 'Medium',
    assigneeId: m['assigneeId'],
    dueDate: m['dueDate'],
    status: m['status'] ?? 'Todo',
    completed: (m['completed'] ?? 0) == 1,
  );
}