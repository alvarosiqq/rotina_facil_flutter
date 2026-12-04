import 'package:flutter/foundation.dart';
import 'task.dart';
import 'task_repository.dart';

enum TaskStatus { idle, loading, success, empty, error }
class TaskViewModel extends ChangeNotifier {
  final TaskRepository repository;
  TaskViewModel(this.repository);
  TaskStatus status = TaskStatus.idle;
  List<Task> tasks = [];
  String? error;
  Future<void> load() async {
    status = TaskStatus.loading; error = null; notifyListeners();
    try { tasks = await repository.list(); status = tasks.isEmpty ? TaskStatus.empty : TaskStatus.success; }
    catch (_) { status = TaskStatus.error; error = 'Não foi possível carregar. Verifique a conexão e tente novamente.'; }
    notifyListeners();
  }
  Future<void> save({String? id, required String title, String notes = ''}) async {
    final clean = title.trim(); if (clean.isEmpty) throw ArgumentError('Informe um título');
    await repository.save(Task(id: id ?? '', title: clean, notes: notes.trim(), ownerId: '', updatedAt: DateTime.now()));
    await load();
  }
  Future<void> toggle(Task task) async {
    await repository.save(task.copyWith(done: !task.done)); await load();
  }
  Future<void> remove(Task task) async { await repository.delete(task.id); await load(); }
}
