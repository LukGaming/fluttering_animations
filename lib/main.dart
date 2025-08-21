import 'package:flutter/material.dart';
import 'package:fluttering_animations/lessons/lesson_01.dart';
import 'package:fluttering_animations/lessons/lesson_02.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Lesson02(),
    );
  }
}
