import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> _tasks = [];
  final _titleController = TextEditingController();
  final _courseController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    // Load existing tasks from local storage on app startup
    _loadTasks();
  }

  // Part C (c): Load tasks from SharedPreferences
  // This method checks if there's any saved data. If not, it loads default tasks.
  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksJson = prefs.getString('tasks');
    
    if (tasksJson != null) {
      // Decode the JSON string back into a list of Task objects
      final List<dynamic> decoded = jsonDecode(tasksJson);
      setState(() {
        _tasks = decoded.map((item) => Task.fromJson(item)).toList();
      });
    } else {
      // Part B (b): Create a hardcoded list for the first run or if data is missing
      setState(() {
        _tasks = [
          Task(
            title: "Study for Midsem",
            courseCode: "IT 301",
            dueDate: DateTime.now().add(const Duration(days: 2)),
          ),
          Task(
            title: "Submit Web Project",
            courseCode: "IT 305",
            dueDate: DateTime.now().add(const Duration(days: 5)),
          ),
          Task(
            title: "Read Flutter Docs",
            courseCode: "IT 303",
            dueDate: DateTime.now().add(const Duration(days: 1)),
          ),
        ];
      });
      // Save the initial list to persist it immediately
      _saveTasks();
    }
  }

  // Part C (c): Save the current task list to SharedPreferences as a JSON string
  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    // Convert the list of tasks to a JSON string for storage
    final String encoded = jsonEncode(_tasks.map((t) => t.toJson()).toList());
    await prefs.setString('tasks', encoded);
  }

  // Part C (a): Add new task
  void _addTask() {
    if (_titleController.text.isEmpty || _courseController.text.isEmpty || _selectedDate == null) {
      return;
    }

    setState(() {
      _tasks.add(Task(
        title: _titleController.text,
        courseCode: _courseController.text,
        dueDate: _selectedDate!,
      ));
    });

    _saveTasks();
    Navigator.pop(context);
    _titleController.clear();
    _courseController.clear();
    _selectedDate = null;
  }

  // Part C (b): Toggle task status
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isComplete = !_tasks[index].isComplete;
    });
    _saveTasks();
  }

  // Part C (a): Dialog to add task
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add New Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Task Title'),
              ),
              TextField(
                controller: _courseController,
                decoration: const InputDecoration(labelText: 'Course Code'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(_selectedDate == null 
                    ? 'No date chosen' 
                    : 'Date: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'),
                  const Spacer(),
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) {
                        setDialogState(() => _selectedDate = picked);
                      }
                    },
                    child: const Text('Select Date'),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: _addTask,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {}),
          ),
        ],
      ),
      body: _tasks.isEmpty
          ? const Center(child: Text('No tasks yet!'))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                return TaskTile(
                  task: _tasks[index],
                  onToggle: (_) => _toggleTask(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
