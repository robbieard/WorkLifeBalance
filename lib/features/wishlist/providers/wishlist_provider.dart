import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../core/models/wishlist_model.dart';
import '../../../core/services/hive_service.dart';

final wishlistProvider = StateNotifierProvider<WishlistNotifier, List<WishlistModel>>((ref) {
  return WishlistNotifier();
});

class WishlistNotifier extends StateNotifier<List<WishlistModel>> {
  WishlistNotifier() : super([]) {
    _loadWishlist();
  }

  void _loadWishlist() {
    final box = HiveService.getWishlistBox();
    state = box.values.toList();
  }

  Future<void> addWishlistItem({
    required String title,
    String? description,
    String? imageUrl,
    double? estimatedCost,
    String category = 'other',
    int priority = 3,
    List<String>? notes,
  }) async {
    final item = WishlistModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      imageUrl: imageUrl,
      estimatedCost: estimatedCost,
      category: category,
      priority: priority,
      createdAt: DateTime.now(),
      notes: notes,
    );

    final box = HiveService.getWishlistBox();
    await box.put(item.id, item);
    _loadWishlist();
  }

  Future<void> updateWishlistItem(WishlistModel item) async {
    final box = HiveService.getWishlistBox();
    await box.put(item.id, item);
    _loadWishlist();
  }

  Future<void> toggleAchieved(String itemId) async {
    final box = HiveService.getWishlistBox();
    final item = box.get(itemId);
    if (item != null) {
      final updatedItem = item.copyWith(
        isAchieved: !item.isAchieved,
        achievedAt: !item.isAchieved ? DateTime.now() : null,
      );
      await box.put(itemId, updatedItem);
      _loadWishlist();
    }
  }

  Future<void> deleteWishlistItem(String itemId) async {
    final box = HiveService.getWishlistBox();
    await box.delete(itemId);
    _loadWishlist();
  }

  List<WishlistModel> getActiveWishlist() {
    return state.where((item) => !item.isAchieved).toList()
      ..sort((a, b) => b.priority.compareTo(a.priority));
  }

  List<WishlistModel> getAchievedWishlist() {
    return state.where((item) => item.isAchieved).toList();
  }

  List<WishlistModel> getByCategory(String category) {
    return state.where((item) => item.category == category && !item.isAchieved).toList();
  }
}