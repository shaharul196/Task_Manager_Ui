import 'package:flutter/material.dart';
import 'package:task_manager_app_01/note_app/screens/splash_screen.dart';

class NodeApp extends StatelessWidget {
  const NodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
    );
  }
}
