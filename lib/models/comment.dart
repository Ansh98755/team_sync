class Comment {
  final String id;
  final String taskId;
  final String authorId;
  final String text;
  final String createdAt; // ISO string


  Comment({required this.id, required this.taskId, required this.authorId, required this.text, required this.createdAt});


  Map<String, dynamic> toMap() => {
    'id': id,
    'taskId': taskId,
    'authorId': authorId,
    'text': text,
    'createdAt': createdAt,
  };


  static Comment fromMap(Map<String, dynamic> m) => Comment(
    id: m['id'],
    taskId: m['taskId'],
    authorId: m['authorId'],
    text: m['text'] ?? '',
    createdAt: m['createdAt'] ?? DateTime.now().toIso8601String(),
  );
}