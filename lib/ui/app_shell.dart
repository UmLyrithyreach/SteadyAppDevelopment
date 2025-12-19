import 'package:flutter/material.dart';
import 'package:steady/ui/home/homescreen.dart';
import 'package:steady/ui/tracker/tracker.dart';
import '../data/habits.dart';
import '../model/task.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;
  late List<Task> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = List.from(habits);
  }

  void _completeTask(String taskId) {
    setState(() {
      final index = _tasks.indexWhere((task) => task.id == taskId);
      if (index != -1) {
        _tasks[index] = _tasks[index].copyWith(isCompleted: true);
      }
    });
  }

  void _deleteTask(String taskId) {
    setState(() {
      _tasks.removeWhere((task) => task.id == taskId);
    });
  }

  int get _completedCount {
    return _tasks.where((task) => task.isCompleted).length;
  }

  int get _completionRate {
    if (_tasks.isEmpty) return 0;
    return ((_completedCount / _tasks.length) * 100).round();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomescreenContent(
        tasks: _tasks,
        onCompleteTask: _completeTask,
        onDeleteTask: _deleteTask,
      ),
      const Placeholder(child: Text('Add Screen')),
      TrackerContent(
        tasks: _tasks,
        completionRate: _completionRate,
      ),
      const Placeholder(child: Text('Inspire Screen')),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        unselectedItemColor: Colors.blue.shade200,
        selectedItemColor: Colors.blue,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Tracker',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.visibility),
            label: 'Inspire',
          ),
        ],
      ),
    );
  }
}
