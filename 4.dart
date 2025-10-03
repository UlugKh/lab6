import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    // change which provider you want here
    ChangeNotifierProvider(
      create: (_) => TodoListModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const TodoPage(),
    );
  }
}

// Task2
/*
class UserModel extends ChangeNotifier {
  String _usr = "Guest";
  String get usr => _usr;

  void promote() {
    _usr = "Admin";
    notifyListeners();
  }
}

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Example")),
      body: Center(
        child: Consumer<UserModel>(
          builder: (context, u, _) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Hello, ${u.usr}"),
              ElevatedButton(
                onPressed: u.promote,
                child: const Text("Become Admin"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/

// Task3
/*
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void inc() {
    _count++;
    notifyListeners();
  }

  void dec() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>();
    return Scaffold(
      appBar: AppBar(title: const Text("Counter++")),
      body: Center(child: Text("Count: ${counter.count}")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: counter.dec, child: const Icon(Icons.remove)),
          const SizedBox(width: 10),
          FloatingActionButton(onPressed: counter.reset, child: const Icon(Icons.refresh)),
          const SizedBox(width: 10),
          FloatingActionButton(onPressed: counter.inc, child: const Icon(Icons.add)),
        ],
      ),
    );
  }
}
*/

// Task4
/*
class ThemeModel extends ChangeNotifier {
  bool isDark = false;
  void toggle() {
    isDark = !isDark;
    notifyListeners();
  }
}

class ThemeApp extends StatelessWidget {
  const ThemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeModel>();
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: theme.isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(title: const Text("Theme Switcher")),
        body: Center(
          child: Switch(
            value: theme.isDark,
            onChanged: (_) => theme.toggle(),
          ),
        ),
      ),
    );
  }
}
*/

// Task5
class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => _tasks;

  void addTask(String t) {
    _tasks.add(t);
    notifyListeners();
  }

  void removeTask(int i) {
    _tasks.removeAt(i);
    notifyListeners();
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final todo = context.watch<TodoListModel>();
    return Scaffold(
      appBar: AppBar(title: const Text("Todos")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(controller: _ctrl),
          ),
          ElevatedButton(
            onPressed: () {
              if (_ctrl.text.isNotEmpty) {
                todo.addTask(_ctrl.text);
                _ctrl.clear();
              }
            },
            child: const Text("Add Task"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todo.tasks.length,
              itemBuilder: (_, i) => ListTile(
                title: Text(todo.tasks[i]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => todo.removeTask(i),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
