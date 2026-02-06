import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/models/goal_model.dart';
import '../../../core/services/hive_service.dart';

final goalsProvider = StateNotifierProvider<GoalsNotifier, List<GoalModel>>((ref) {
  return GoalsNotifier();
});

class GoalsNotifier extends StateNotifier<List<GoalModel>> {
  GoalsNotifier() : super([]) {
    _loadGoals();
  }

  void _loadGoals() {
    final box = HiveService.getGoalsBox();
    state = box.values.toList();
  }

  Future<void> addGoal({
    required String title,
    String? description,
    String category = 'other',
    required DateTime targetDate,
    List<String>? milestones,
    String? motivation,
  }) async {
    final goal = GoalModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      category: category,
      targetDate: targetDate,
      createdAt: DateTime.now(),
      milestones: milestones,
      motivation: motivation,
    );

    final box = HiveService.getGoalsBox();
    await box.put(goal.id, goal);
    _loadGoals();
  }

  Future<void> updateGoal(GoalModel goal) async {
    final box = HiveService.getGoalsBox();
    await box.put(goal.id, goal);
    _loadGoals();
  }

  Future<void> updateProgress(String goalId, int progress) async {
    final box = HiveService.getGoalsBox();
    final goal = box.get(goalId);
    if (goal != null) {
      final updatedGoal = goal.copyWith(
        progress: progress.clamp(0, 100),
        isCompleted: progress >= 100,
        completedAt: progress >= 100 ? DateTime.now() : null,
      );
      await box.put(goalId, updatedGoal);
      _loadGoals();
    }
  }

  Future<void> deleteGoal(String goalId) async {
    final box = HiveService.getGoalsBox();
    await box.delete(goalId);
    _loadGoals();
  }

  List<GoalModel> getActiveGoals() {
    return state.where((goal) => !goal.isCompleted).toList()
      ..sort((a, b) => a.targetDate.compareTo(b.targetDate));
  }

  List<GoalModel> getCompletedGoals() {
    return state.where((goal) => goal.isCompleted).toList();
  }

  List<GoalModel> getByCategory(String category) {
    return state.where((goal) => goal.category == category && !goal.isCompleted).toList();
  }
}