import 'package:dsa_app/features/algorithms/al_menu.dart';
import 'package:dsa_app/features/data_structures/ds_menu.dart';
import 'package:dsa_app/features/home/home.dart';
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
      title: 'Flutter Demo',
      theme: ThemeData(),
      home: const AlMenu(), // Set DsMenu as the home screen
    );
  }
}
