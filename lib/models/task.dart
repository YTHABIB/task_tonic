// lib/models/task.dart
import 'dart:convert';

class Task {
  final String id;
  final String title;
  final String priority;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.priority = 'Medium',
    this.isCompleted = false,
  });

  Task copyWith({
    String? id,
    String? title,
    String? priority,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  // --- লোকাল স্টোরেজে সেভ করার জন্য ---
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'priority': priority,
      'isCompleted': isCompleted,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      priority: map['priority'] ?? 'Medium',
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));
}