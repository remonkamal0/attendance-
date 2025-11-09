import 'package:flutter/material.dart';
import 'features/dashboard/widgets/fancy_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Team Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const MainMenu(), // 🔥 دي الصفحة الرئيسية
    );
  }
}
