import 'package:hive/hive.dart';

part 'goal_model.g.dart';

@HiveType(typeId: 2)
class GoalModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  late String category; // 'career', 'health', 'financial', 'personal', 'other'

  @HiveField(4)
  late DateTime targetDate;

  @HiveField(5)
  late int progress; // 0-100

  @HiveField(6)
  late bool isCompleted;

  @HiveField(7)
  late DateTime createdAt;

  @HiveField(8)
  DateTime? completedAt;

  @HiveField(9)
  List<String>? milestones;

  @HiveField(10)
  String? motivation;

  GoalModel({
    required this.id,
    required this.title,
    this.description,
    this.category = 'other',
    required this.targetDate,
    this.progress = 0,
    this.isCompleted = false,
    required this.createdAt,
    this.completedAt,
    this.milestones,
    this.motivation,
  });

  GoalModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? targetDate,
    int? progress,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
    List<String>? milestones,
    String? motivation,
  }) {
    return GoalModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      targetDate: targetDate ?? this.targetDate,
      progress: progress ?? this.progress,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      milestones: milestones ?? this.milestones,
      motivation: motivation ?? this.motivation,
    );
  }
}