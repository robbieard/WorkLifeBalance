import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/models/wishlist_model.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/wishlist_provider.dart';

class WishlistCard extends ConsumerWidget {
  final WishlistModel item;

  const WishlistCard({super.key, required this.item});

  Future<void> _launchUrl(String url) async {
    if (url.isNotEmpty) {
      final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        border: Border.all(color: const Color(0xFFFEFEFE), width: 2),
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFEFEFE),
            offset: const Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              item.title,
              style: const TextStyle(
                color: Color(0xFFFEFEFE),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Price
            if (item.estimatedCost != null)
              Text(
                'Rp ${item.estimatedCost!.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Color(0xFF7E7E7E),
                  fontSize: 15,
                ),
              ),
            
            const SizedBox(height: 12),
            
            // Description
            if (item.description != null)
              Text(
                item.description!,
                style: const TextStyle(
                  color: Color(0xFF7E7E7E),
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            
            const SizedBox(height: 16),
            
            // Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Link Button
                if (item.notes != null && item.notes!.isNotEmpty)
                  GestureDetector(
                    onTap: () => _launchUrl(item.notes!.first),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFFEFEFE)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.link,
                            color: Color(0xFFFEFEFE),
                            size: 16,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'OPEN LINK',
                            style: TextStyle(
                              color: Color(0xFFFEFEFE),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                
                // Delete Button
                IconButton(
                  onPressed: () {
                    ref.read(wishlistProvider.notifier).deleteWishlistItem(item.id);
                  },
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                    size: 20,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}