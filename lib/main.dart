import 'package:flutter/material.dart';
import 'homepage.dart';

void main() {
  runApp(const TaskScoreApp());
}

class TaskScoreApp extends StatelessWidget {
  const TaskScoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Task Score',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: const Homepage(),
    );
  }
}