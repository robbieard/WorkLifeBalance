import 'package:hive/hive.dart';

part 'planning_model.g.dart';

@HiveType(typeId: 3)
class PlanningModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  late DateTime startDate;

  @HiveField(4)
  DateTime? endDate;

  @HiveField(5)
  late String type; // 'daily', 'weekly', 'monthly', 'project'

  @HiveField(6)
  List<String>? activities;

  @HiveField(7)
  late DateTime createdAt;

  @HiveField(8)
  String? notes;

  @HiveField(9)
  late bool isActive;

  PlanningModel({
    required this.id,
    required this.title,
    this.description,
    required this.startDate,
    this.endDate,
    this.type = 'daily',
    this.activities,
    required this.createdAt,
    this.notes,
    this.isActive = true,
  });

  PlanningModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    String? type,
    List<String>? activities,
    DateTime? createdAt,
    String? notes,
    bool? isActive,
  }) {
    return PlanningModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      type: type ?? this.type,
      activities: activities ?? this.activities,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
    );
  }
}