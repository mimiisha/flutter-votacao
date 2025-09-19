import 'package:flutter/material.dart';
import 'vote_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Placar de Votação',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const VotePage(),
    );
  }
}
