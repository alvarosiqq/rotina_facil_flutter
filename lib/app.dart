import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/session_view_model.dart';
import 'features/auth/login_page.dart';
import 'features/tasks/tasks_page.dart';

class RotinaFacilApp extends StatelessWidget {
  const RotinaFacilApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Rotina Fácil',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
    home: Consumer<SessionViewModel>(
      builder: (_, session, __) {
        if (session.isRestoring) return const Scaffold(body: Center(child: CircularProgressIndicator()));
        return session.user == null ? const LoginPage() : const TasksPage();
      },
    ),
  );
}
