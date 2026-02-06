import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';
import '../models/wishlist_model.dart';
import '../models/goal_model.dart';
import '../models/planning_model.dart';

class HiveService {
  static const String tasksBox = 'tasks';
  static const String wishlistBox = 'wishlist';
  static const String goalsBox = 'goals';
  static const String planningBox = 'planning';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(TaskModelAdapter());
    Hive.registerAdapter(WishlistModelAdapter());
    Hive.registerAdapter(GoalModelAdapter());
    Hive.registerAdapter(PlanningModelAdapter());
    
    // Open boxes
    await Hive.openBox<TaskModel>(tasksBox);
    await Hive.openBox<WishlistModel>(wishlistBox);
    await Hive.openBox<GoalModel>(goalsBox);
    await Hive.openBox<PlanningModel>(planningBox);
  }

  static Box<TaskModel> getTasksBox() => Hive.box<TaskModel>(tasksBox);
  static Box<WishlistModel> getWishlistBox() => Hive.box<WishlistModel>(wishlistBox);
  static Box<GoalModel> getGoalsBox() => Hive.box<GoalModel>(goalsBox);
  static Box<PlanningModel> getPlanningBox() => Hive.box<PlanningModel>(planningBox);
}