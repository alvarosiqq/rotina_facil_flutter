import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_service.dart';

class SessionViewModel extends ChangeNotifier {
  final AuthService service;
  SessionViewModel(this.service);
  User? user;
  bool isRestoring = true;
  String? error;
  Future<void> restore() async {
    try { user = service.currentUser; } catch (_) { error = 'Não foi possível restaurar a sessão.'; }
    isRestoring = false; notifyListeners();
  }
  Future<bool> signIn(String email, String password) async => _run(() => service.signIn(email, password));
  Future<bool> register(String email, String password) async => _run(() => service.register(email, password));
  Future<bool> _run(Future<void> Function() action) async {
    error = null; notifyListeners();
    try { await action(); user = service.currentUser; return true; }
    on FirebaseAuthException catch (e) { error = e.message ?? 'Falha na autenticação.'; return false; }
    catch (_) { error = 'Falha inesperada. Tente novamente.'; return false; }
    finally { notifyListeners(); }
  }
  Future<void> signOut() async { await service.signOut(); user = null; notifyListeners(); }
}
