// lib/providers/task_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  final String _tasksKey = 'my_daily_tasks';

  TaskProvider() {
    _loadTasks(); // অ্যাপ চালু হলেই ডেটা লোড হবে
  }

  List<Task> get tasks => _tasks;

  int get completedTasksCount => _tasks.where((t) => t.isCompleted).length;
  int get totalTasksCount => _tasks.length;

  double get progressPercentage {
    if (totalTasksCount == 0) return 0.0;
    return completedTasksCount / totalTasksCount;
  }

  // --- লোকাল স্টোরেজ থেকে ডেটা লোড করা ---
  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? tasksJson = prefs.getStringList(_tasksKey);

    if (tasksJson != null) {
      _tasks = tasksJson.map((taskStr) => Task.fromJson(taskStr)).toList();
      notifyListeners();
    }
  }

  // --- লোকাল স্টোরেজে ডেটা সেভ করা ---
  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> tasksJson = _tasks.map((task) => task.toJson()).toList();
    await prefs.setStringList(_tasksKey, tasksJson);
  }

  // টাস্ক অ্যাড করা
  bool addTask(String title, String priority) {
    if (_tasks.length >= 6) {
      return false;
    }

    final newTask = Task(
      id: DateTime.now().toString(),
      title: title,
      priority: priority,
    );

    _tasks.add(newTask);
    _saveTasks(); // সেভ করা হচ্ছে
    notifyListeners();
    return true;
  }

  // টাস্ক কমপ্লিট করা
  void toggleTaskCompletion(String id) {
    final taskIndex = _tasks.indexWhere((t) => t.id == id);
    if (taskIndex != -1) {
      _tasks[taskIndex].isCompleted = !_tasks[taskIndex].isCompleted;
      _saveTasks(); // সেভ করা হচ্ছে
      notifyListeners();
    }
  }

  // টাস্ক আপডেট করা (Edit)
  void updateTask(Task updatedTask) {
    final taskIndex = _tasks.indexWhere((t) => t.id == updatedTask.id);
    if (taskIndex != -1) {
      _tasks[taskIndex] = updatedTask;
      _saveTasks(); // সেভ করা হচ্ছে
      notifyListeners();
    }
  }

  // টাস্ক রিমুভ করা
  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveTasks(); // সেভ করা হচ্ছে
    notifyListeners();
  }
}