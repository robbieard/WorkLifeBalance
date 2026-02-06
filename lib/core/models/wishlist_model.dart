import 'package:hive/hive.dart';

part 'wishlist_model.g.dart';

@HiveType(typeId: 1)
class WishlistModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  String? imageUrl;

  @HiveField(4)
  double? estimatedCost;

  @HiveField(5)
  late String category; // 'travel', 'gadget', 'experience', 'other'

  @HiveField(6)
  late int priority; // 1-5 stars

  @HiveField(7)
  late bool isAchieved;

  @HiveField(8)
  late DateTime createdAt;

  @HiveField(9)
  DateTime? achievedAt;

  @HiveField(10)
  List<String>? notes;

  WishlistModel({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    this.estimatedCost,
    this.category = 'other',
    this.priority = 3,
    this.isAchieved = false,
    required this.createdAt,
    this.achievedAt,
    this.notes,
  });

  WishlistModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    double? estimatedCost,
    String? category,
    int? priority,
    bool? isAchieved,
    DateTime? createdAt,
    DateTime? achievedAt,
    List<String>? notes,
  }) {
    return WishlistModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      isAchieved: isAchieved ?? this.isAchieved,
      createdAt: createdAt ?? this.createdAt,
      achievedAt: achievedAt ?? this.achievedAt,
      notes: notes ?? this.notes,
    );
  }
}