import 'package:flutter/material.dart';
import '../models/task_model.dart';
import 'package:uuid/uuid.dart';

//UUID - Universally Unique Identifier
//create a random Strings like "f47Ac10B  - 58cc - a5678 - 0785j3Gb79"

class ScheduleProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [];
  final Uuid _uuid = const Uuid();

  List<TaskModel> get tasks => _tasks;

  void addtask({

    required String title,
    required String category,
    required DateTime date,
    required TimeOfDay startTime,
    required TimeOfDay endTime,
    required int urgency,
    required int importance,
    required double estimatedEffordHours,
    required String energyLevel,

}) {
    final newTask = TaskModel(id: _uuid.v4(),
      title: title,
      category: category,
      date: date,
      startTime: startTime,
      endTime: endTime,
      urgency: urgency,
      importance: importance,
      estimatedEffortHours: estimatedEffordHours,
      energyLevel: energyLevel,
    );
    _tasks.add(newTask);
    notifyListeners();
  }
  void removeTasks(String id){
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}


