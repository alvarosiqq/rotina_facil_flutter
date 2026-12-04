class Task {
  final String id, title, notes, ownerId;
  final bool done;
  final DateTime updatedAt;
  const Task({required this.id, required this.title, this.notes = '', required this.ownerId, this.done = false, required this.updatedAt});
  Map<String, Object?> toMap() => {'title': title, 'notes': notes, 'ownerId': ownerId, 'done': done, 'updatedAt': updatedAt.toIso8601String()};
  factory Task.fromMap(String id, Map<String, dynamic> map) => Task(
    id: id, title: map['title'] as String? ?? '', notes: map['notes'] as String? ?? '',
    ownerId: map['ownerId'] as String? ?? '', done: map['done'] as bool? ?? false,
    updatedAt: DateTime.tryParse(map['updatedAt'] as String? ?? '') ?? DateTime.now(),
  );
  Task copyWith({String? title, String? notes, bool? done}) => Task(id: id, title: title ?? this.title, notes: notes ?? this.notes, ownerId: ownerId, done: done ?? this.done, updatedAt: DateTime.now());
}
