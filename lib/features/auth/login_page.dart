import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'session_view_model.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController(), password = TextEditingController();
  bool creating = false, busy = false;
  @override void dispose() { email.dispose(); password.dispose(); super.dispose(); }
  Future<void> submit() async {
    setState(() => busy = true);
    final ok = creating
      ? await context.read<SessionViewModel>().register(email.text, password.text)
      : await context.read<SessionViewModel>().signIn(email.text, password.text);
    if (!mounted) return;
    setState(() => busy = false);
    if (!ok) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.read<SessionViewModel>().error ?? 'Não foi possível entrar')));
  }
  @override Widget build(BuildContext context) => Scaffold(
    body: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.check_circle_outline, size: 64), const SizedBox(height: 12),
        Text('Rotina Fácil', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 24),
        TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'E-mail')),
        TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Senha')),
        const SizedBox(height: 20),
        FilledButton(onPressed: busy ? null : submit, child: busy ? const CircularProgressIndicator() : Text(creating ? 'Criar conta' : 'Entrar')),
        TextButton(onPressed: () => setState(() => creating = !creating), child: Text(creating ? 'Já tenho conta' : 'Criar uma conta')),
      ]),
    ))),
  );
}
