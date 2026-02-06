import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/models/planning_model.dart';
import '../../../core/services/hive_service.dart';

final planningProvider = StateNotifierProvider<PlanningNotifier, List<PlanningModel>>((ref) {
  return PlanningNotifier();
});

class PlanningNotifier extends StateNotifier<List<PlanningModel>> {
  PlanningNotifier() : super([]) {
    _loadPlanning();
  }

  void _loadPlanning() {
    final box = HiveService.getPlanningBox();
    state = box.values.toList();
  }

  Future<void> addPlan({
    required String title,
    String? description,
    required DateTime startDate,
    DateTime? endDate,
    String type = 'daily',
    List<String>? activities,
    String? notes,
  }) async {
    final plan = PlanningModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      startDate: startDate,
      endDate: endDate,
      type: type,
      activities: activities,
      createdAt: DateTime.now(),
      notes: notes,
    );

    final box = HiveService.getPlanningBox();
    await box.put(plan.id, plan);
    _loadPlanning();
  }

  Future<void> updatePlan(PlanningModel plan) async {
    final box = HiveService.getPlanningBox();
    await box.put(plan.id, plan);
    _loadPlanning();
  }

  Future<void> toggleActive(String planId) async {
    final box = HiveService.getPlanningBox();
    final plan = box.get(planId);
    if (plan != null) {
      final updatedPlan = plan.copyWith(
        isActive: !plan.isActive,
      );
      await box.put(planId, updatedPlan);
      _loadPlanning();
    }
  }

  Future<void> deletePlan(String planId) async {
    final box = HiveService.getPlanningBox();
    await box.delete(planId);
    _loadPlanning();
  }

  List<PlanningModel> getActivePlans() {
    return state.where((plan) => plan.isActive).toList()
      ..sort((a, b) => b.startDate.compareTo(a.startDate));
  }

  List<PlanningModel> getPlansByType(String type) {
    return state.where((plan) => plan.type == type && plan.isActive).toList();
  }
}