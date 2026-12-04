import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'task.dart';

class TaskRepository {
  final FirebaseFirestore? db;
  final FirebaseAuth? auth;
  TaskRepository({this.db, this.auth});
  FirebaseFirestore get _database => db ?? FirebaseFirestore.instance;
  FirebaseAuth get _authentication => auth ?? FirebaseAuth.instance;
  String get _uid => _authentication.currentUser?.uid ?? (throw StateError('Sessão expirada'));
  CollectionReference<Map<String, dynamic>> get _collection => _database.collection('users').doc(_uid).collection('tasks');

  Future<List<Task>> list() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final snap = await _collection.orderBy('updatedAt', descending: true).get().timeout(const Duration(seconds: 10));
      final tasks = snap.docs.map((d) => Task.fromMap(d.id, d.data())).toList();
      await prefs.setString('tasks_$_uid', jsonEncode(tasks.map((t) => {'id': t.id, ...t.toMap()}).toList()));
      return tasks;
    } catch (_) {
      final raw = prefs.getString('tasks_$_uid');
      if (raw == null) rethrow;
      final rows = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
      return rows.map((m) { final id = m.remove('id') as String; return Task.fromMap(id, m); }).toList();
    }
  }
  Future<void> save(Task task) async {
    final data = task.toMap()..['ownerId'] = _uid;
    if (task.id.isEmpty) { await _collection.add(data); }
    else { await _collection.doc(task.id).set(data, SetOptions(merge: true)); }
  }
  Future<void> delete(String id) => _collection.doc(id).delete();
}
