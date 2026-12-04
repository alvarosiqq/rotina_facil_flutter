import 'package:flutter_test/flutter_test.dart';
import 'package:rotina_facil/features/tasks/task.dart';
import 'package:rotina_facil/features/tasks/task_repository.dart';
import 'package:rotina_facil/features/tasks/task_view_model.dart';

class FakeTaskRepository extends TaskRepository {
  List<Task> data = [];
  bool fail = false;
  @override Future<List<Task>> list() async { if (fail) throw Exception('offline'); return data; }
  @override Future<void> save(Task task) async { data.add(task); }
  @override Future<void> delete(String id) async { data.removeWhere((t) => t.id == id); }
}
void main() {
  test('carrega estado vazio quando não existem tarefas', () async {
    final vm = TaskViewModel(FakeTaskRepository());
    await vm.load();
    expect(vm.status, TaskStatus.empty);
  });
  test('mapeia falha de leitura para estado de erro', () async {
    final repo = FakeTaskRepository()..fail = true;
    final vm = TaskViewModel(repo);
    await vm.load();
    expect(vm.status, TaskStatus.error);
    expect(vm.error, isNotNull);
  });
  test('não aceita título vazio', () async {
    final vm = TaskViewModel(FakeTaskRepository());
    await expectLater(vm.save(title: '  '), throwsArgumentError);
  });
}
