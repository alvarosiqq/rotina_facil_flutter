import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/auth_service.dart';
import 'features/auth/session_view_model.dart';
import 'features/tasks/task_repository.dart';
import 'features/tasks/task_view_model.dart';
import 'features/weather/weather_service.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Requer configuração Firebase nativa no projeto Android/iOS.
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => AuthService()),
        Provider(create: (_) => TaskRepository()),
        Provider(create: (_) => WeatherService()),
        ChangeNotifierProvider(create: (context) => SessionViewModel(context.read<AuthService>())..restore()),
        ChangeNotifierProvider(create: (context) => TaskViewModel(context.read<TaskRepository>())),
      ],
      child: const RotinaFacilApp(),
    ),
  );
}
