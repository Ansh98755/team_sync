class Activity {
  final String id;
  final String text;
  final String timestamp;


  Activity({required this.id, required this.text, required this.timestamp});


  Map<String, dynamic> toMap() => {
    'id': id,
    'text': text,
    'timestamp': timestamp,
  };


  static Activity fromMap(Map<String, dynamic> m) => Activity(
    id: m['id'],
    text: m['text'] ?? '',
    timestamp: m['timestamp'] ?? DateTime.now().toIso8601String(),
  );
}