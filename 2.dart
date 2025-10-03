import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Task5ColorBox(),
    );
  }
}

// Task2
/*
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _decrementCounter() {
    setState(() => _counter--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(child: Text('Count: $_counter')),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _decrementCounter, child: const Icon(Icons.remove)),
          const SizedBox(width: 16),
          FloatingActionButton(onPressed: _incrementCounter, child: const Icon(Icons.add)),
        ],
      ),
    );
  }
}
*/

// Task3
/*
class ToggleTextPage extends StatefulWidget {
  const ToggleTextPage({super.key});

  @override
  State<ToggleTextPage> createState() => _ToggleTextPageState();
}

class _ToggleTextPageState extends State<ToggleTextPage> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toggle Text')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isVisible) const Text('Hello'),
            ElevatedButton(
              onPressed: () => setState(() => _isVisible = !_isVisible),
              child: const Text('Toggle'),
            ),
          ],
        ),
      ),
    );
  }
}
*/

// Task4
/*
class ItemsListPage extends StatefulWidget {
  const ItemsListPage({super.key});

  @override
  State<ItemsListPage> createState() => _ItemsListPageState();
}

class _ItemsListPageState extends State<ItemsListPage> {
  final _controller = TextEditingController();
  final _items = <String>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: Column(
        children: [
          TextField(controller: _controller),
          ElevatedButton(
            onPressed: () {
              if (_controller.text.isNotEmpty) {
                setState(() {
                  _items.add(_controller.text);
                  _controller.clear();
                });
              }
            },
            child: const Text('Add'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (_, i) => ListTile(title: Text(_items[i])),
            ),
          ),
        ],
      ),
    );
  }
}
*/

// Task5
class Task5ColorBox extends StatefulWidget {
  const Task5ColorBox({super.key});

  @override
  State<Task5ColorBox> createState() => _Task5ColorBoxState();
}

class _Task5ColorBoxState extends State<Task5ColorBox> {
  Color _color = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Box')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 200, height: 200, color: _color),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () => setState(() => _color = Colors.red), child: const Text('Red')),
                ElevatedButton(onPressed: () => setState(() => _color = Colors.green), child: const Text('Green')),
                ElevatedButton(onPressed: () => setState(() => _color = Colors.blue), child: const Text('Blue')),
              ],
            )
          ],
        ),
      ),
    );
  }
}
