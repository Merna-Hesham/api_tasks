import 'package:api_tasks/recipe_screen.dart';
import 'package:api_tasks/users_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'API Tasks',
      home: UsersScreen(),
    );
  }
}
