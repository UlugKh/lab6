import 'package:flutter/material.dart';

//task 2 chosen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: NameManager(),
    );
  }
}

class NameManager extends StatefulWidget {
  const NameManager({super.key});

  @override
  State<NameManager> createState() => _NameManagerState();
}

class _NameManagerState extends State<NameManager> {
  String _user = "Guest";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Greeting Example")),
      body: Center(
        child: Greeting(msg: _user),
      ),
    );
  }
}

class Greeting extends StatelessWidget {
  final String msg;

  const Greeting({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Text("Hello, $msg!", style: const TextStyle(fontSize: 24));
  }
}
