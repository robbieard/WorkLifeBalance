import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/fancy_button.dart';
import '../../../core/widgets/custom_text_input.dart';
import '../providers/wishlist_provider.dart';
import '../widgets/wishlist_card.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider);
    final activeItems = wishlist.where((w) => !w.isAchieved).toList();

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              children: [
                // Lottie Animation
                Center(
                  child: SizedBox(
                    height: 150,
                    child: Lottie.asset(
                      'assets/lottie/wishlist.json',
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.favorite, size: 80, color: AppColors.metallicGold);
                      },
                    ),
                  ),
                ),
                
                // Add Wishlist Section
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _AddWishlistForm(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                
                // Wishlist Items
                if (activeItems.isEmpty)
                  const _EmptyState(),
                
                if (activeItems.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(
                      'My Wishlist',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.metallicGold,
                      ),
                    ),
                  ),
                
                ...activeItems.map((item) => WishlistCard(item: item)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddWishlistForm extends ConsumerStatefulWidget {
  @override
  ConsumerState<_AddWishlistForm> createState() => _AddWishlistFormState();
}

class _AddWishlistFormState extends ConsumerState<_AddWishlistForm> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _linkController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _linkController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _addWishlistItem() {
    if (_nameController.text.isNotEmpty) {
      final price = double.tryParse(_priceController.text.replaceAll(',', ''));
      final notes = _linkController.text.isNotEmpty ? [_linkController.text] : null;
      
      ref.read(wishlistProvider.notifier).addWishlistItem(
        title: _nameController.text,
        description: _descController.text.isNotEmpty ? _descController.text : null,
        estimatedCost: price,
        notes: notes,
      );
      
      _nameController.clear();
      _priceController.clear();
      _linkController.clear();
      _descController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextInput(
          placeholder: 'Enter item name...',
          controller: _nameController,
        ),
        Row(
          children: [
            Expanded(
              child: CustomTextInput(
                placeholder: 'Price (optional)...',
                controller: _priceController,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextInput(
                placeholder: 'Link (optional)...',
                controller: _linkController,
              ),
            ),
          ],
        ),
        CustomTextInput(
          placeholder: 'Description (optional)...',
          controller: _descController,
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: FancyButton(
            text: 'Add to Wishlist',
            onPressed: _addWishlistItem,
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.favorite_outline,
            size: 80,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: 24),
          Text(
            'No Wishlist Items',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first wishlist item above',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}