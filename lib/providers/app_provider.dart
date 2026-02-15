import 'package:flutter/material.dart';
import '../models/time_entry.dart';
import '../models/project.dart';
import '../models/task.dart';

class AppProvider extends ChangeNotifier {
  final List<TimeEntry> _entries = [];
  final List<Project> _projects = [];
  final List<Task> _tasks = [];

  List<TimeEntry> get entries => _entries;
  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;

  // ---------------- TIME ENTRIES ----------------

  void addEntry(TimeEntry entry) {
    _entries.add(entry);
    notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((entry) => entry.id == id);
    notifyListeners();
  }

  double get totalHours {
    return _entries.fold(0.0, (sum, item) => sum + item.hours);
  }

  Map<String, List<TimeEntry>> groupedEntries() {
    Map<String, List<TimeEntry>> grouped = {};

    for (var entry in _entries) {
      if (!grouped.containsKey(entry.projectId)) {
        grouped[entry.projectId] = [];
      }
      grouped[entry.projectId]!.add(entry);
    }

    return grouped;
  }

  // ---------------- PROJECTS ----------------

  void addProject(String name) {
    _projects.add(
      Project(
        id: DateTime.now().toString(),
        name: name,
      ),
    );
    notifyListeners();
  }

  // ---------------- TASKS ----------------

  void addTask(String name) {
    _tasks.add(
      Task(
        id: DateTime.now().toString(),
        name: name,
      ),
    );
    notifyListeners();
  }
}
