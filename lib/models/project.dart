class Project {
  final String id;
  final String name;
  final String description;
  final String status; // Planning/Active/Completed
  final String? dueDate; // ISO string


  Project({required this.id, required this.name, required this.description, this.status = 'Planning', this.dueDate});


  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'status': status,
    'dueDate': dueDate,
  };


  static Project fromMap(Map<String, dynamic> m) => Project(
    id: m['id'],
    name: m['name'] ?? '',
    description: m['description'] ?? '',
    status: m['status'] ?? 'Planning',
    dueDate: m['dueDate'],
  );
}