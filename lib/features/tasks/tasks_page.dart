import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../auth/session_view_model.dart';
import '../weather/weather_service.dart';
import '../attachments/image_service.dart';
import 'task_view_model.dart';
import 'task.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});
  @override State<TasksPage> createState() => _TasksPageState();
}
class _TasksPageState extends State<TasksPage> {
  @override void initState() { super.initState(); WidgetsBinding.instance.addPostFrameCallback((_) => context.read<TaskViewModel>().load()); }
  Future<void> edit([Task? task]) async {
    final title = TextEditingController(text: task?.title ?? ''), notes = TextEditingController(text: task?.notes ?? '');
    await showDialog(context: context, builder: (_) => AlertDialog(title: Text(task == null ? 'Nova tarefa' : 'Editar tarefa'), content: Column(mainAxisSize: MainAxisSize.min, children: [
      TextField(controller: title, decoration: const InputDecoration(labelText: 'Título')),
      TextField(controller: notes, decoration: const InputDecoration(labelText: 'Observações')),
    ]), actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
      FilledButton(onPressed: () async { try { await context.read<TaskViewModel>().save(id: task?.id, title: title.text, notes: notes.text); if (mounted) Navigator.pop(context); } catch (e) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()))); } }, child: const Text('Salvar')),
    ]));
    title.dispose(); notes.dispose();
  }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Minhas tarefas'), actions: [
      IconButton(tooltip: 'Consultar clima', icon: const Icon(Icons.cloud_outlined), onPressed: () async {
        try { final weather = await context.read<WeatherService>().forecast(-21.245, -44.999); if (mounted) showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Clima em Lavras (referência)'), content: Text('${weather.temperature.toStringAsFixed(1)} °C — ${weather.description}'))); }
        catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Previsão indisponível no momento.'))); }
      }),
      IconButton(tooltip: 'Sair', icon: const Icon(Icons.logout), onPressed: () => context.read<SessionViewModel>().signOut()),
    ]),
    body: Consumer<TaskViewModel>(builder: (_, vm, __) {
      if (vm.status == TaskStatus.idle || vm.status == TaskStatus.loading) return const Center(child: CircularProgressIndicator());
      if (vm.status == TaskStatus.error) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(vm.error ?? 'Erro'), FilledButton(onPressed: vm.load, child: const Text('Tentar novamente'))]));
      if (vm.status == TaskStatus.empty) return const Center(child: Text('Nenhuma tarefa. Toque em + para começar.'));
      return RefreshIndicator(onRefresh: vm.load, child: ListView.builder(itemCount: vm.tasks.length, itemBuilder: (_, i) {
        final task = vm.tasks[i];
        return ListTile(leading: Checkbox(value: task.done, onChanged: (_) => vm.toggle(task)), title: Text(task.title, style: TextStyle(decoration: task.done ? TextDecoration.lineThrough : null)), subtitle: Text(task.notes), onTap: () => edit(task), trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => vm.remove(task)));
      }));
    }),
    floatingActionButton: FloatingActionButton(onPressed: () => edit(), child: const Icon(Icons.add)),
    bottomNavigationBar: SafeArea(child: TextButton.icon(icon: const Icon(Icons.photo_camera_back_outlined), label: const Text('Anexar foto (opcional)'), onPressed: () async {
      final result = await ImageService().pickPhoto();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result == null ? 'Seleção cancelada; nada foi alterado.' : 'Imagem selecionada: ${result.name} (não enviada ao servidor).')));
    })),
  );
}
