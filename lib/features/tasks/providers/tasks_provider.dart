import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/models/task_model.dart';
import '../../../core/services/hive_service.dart';

final tasksProvider = StateNotifierProvider<TasksNotifier, List<TaskModel>>((ref) {
  return TasksNotifier();
});

class TasksNotifier extends StateNotifier<List<TaskModel>> {
  TasksNotifier() : super([]) {
    _loadTasks();
  }

  void _loadTasks() {
    final box = HiveService.getTasksBox();
    state = box.values.toList();
  }

  Future<void> addTask({
    required String title,
    String? description,
    DateTime? dueDate,
    String priority = 'medium',
    List<String>? tags,
  }) async {
    final task = TaskModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      dueDate: dueDate,
      priority: priority,
      createdAt: DateTime.now(),
      tags: tags,
    );

    final box = HiveService.getTasksBox();
    await box.put(task.id, task);
    _loadTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    final box = HiveService.getTasksBox();
    await box.put(task.id, task);
    _loadTasks();
  }

  Future<void> toggleTaskCompletion(String taskId) async {
    final box = HiveService.getTasksBox();
    final task = box.get(taskId);
    if (task != null) {
      final updatedTask = task.copyWith(
        isCompleted: !task.isCompleted,
        completedAt: !task.isCompleted ? DateTime.now() : null,
      );
      await box.put(taskId, updatedTask);
      _loadTasks();
    }
  }

  Future<void> deleteTask(String taskId) async {
    final box = HiveService.getTasksBox();
    await box.delete(taskId);
    _loadTasks();
  }

  List<TaskModel> getTasksByPriority(String priority) {
    return state.where((task) => task.priority == priority && !task.isCompleted).toList();
  }

  List<TaskModel> getCompletedTasks() {
    return state.where((task) => task.isCompleted).toList();
  }

  List<TaskModel> getPendingTasks() {
    return state.where((task) => !task.isCompleted).toList();
  }
}