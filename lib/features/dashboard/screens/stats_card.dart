import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../tasks/providers/tasks_provider.dart';
import '../../wishlist/providers/wishlist_provider.dart';
import '../../goals/providers/goals_provider.dart';

class StatsCard extends ConsumerStatefulWidget {
  const StatsCard({super.key});

  @override
  ConsumerState<StatsCard> createState() => _StatsCardState();
}

class _StatsCardState extends ConsumerState<StatsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 6))
          ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Offset _dotPosition(double t) {
    if (t < 0.25) {
      return Offset(0.9 - 3.2 * t, 0.1);
    } else if (t < 0.5) {
      return Offset(0.1, 0.1 + 3.2 * (t - 0.25));
    } else if (t < 0.75) {
      return Offset(0.1 + 3.2 * (t - 0.5), 0.9);
    } else {
      return Offset(0.9, 0.9 - 3.2 * (t - 0.75));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);
    final wishlist = ref.watch(wishlistProvider);
    final goals = ref.watch(goalsProvider);
    
    final pendingTasks = tasks.where((t) => !t.isCompleted).length;
    final activeWishlist = wishlist.where((w) => !w.isAchieved).length;
    final activeGoals = goals.where((g) => !g.isCompleted).length;
    
    final totalItems = pendingTasks + activeWishlist + activeGoals;

    return SizedBox(
      width: 300,
      height: 250,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final pos = _dotPosition(_controller.value);
          return Container(
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const RadialGradient(
                radius: 1.2,
                center: Alignment.topLeft,
                colors: [Colors.white, Color(0xFF0C0D0D)],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: pos.dx * 300,
                  top: pos.dy * 250,
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: const Color(0xFF202222)),
                    gradient: const RadialGradient(
                      radius: 1.4,
                      center: Alignment.topLeft,
                      colors: [Color(0xFF444444), Color(0xFF0C0D0D)],
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: 0,
                        left: 0,
                        child: Transform.rotate(
                          angle: pi / 4,
                          child: Container(
                            width: 220,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(100),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.white,
                                  blurRadius: 50,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            totalItems.toString(),
                            style: TextStyle(
                              fontSize: 64,
                              fontWeight: FontWeight.bold,
                              foreground: Paint()
                                ..shader = const LinearGradient(
                                  colors: [Colors.black, Colors.white, Colors.black],
                                ).createShader(
                                  const Rect.fromLTWH(0, 0, 200, 70),
                                ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _StatItem(
                                icon: Icons.check_circle_outline,
                                count: pendingTasks,
                                label: "Tasks",
                              ),
                              _StatItem(
                                icon: Icons.favorite_outline,
                                count: activeWishlist,
                                label: "Wishlist",
                              ),
                              _StatItem(
                                icon: Icons.flag_outlined,
                                count: activeGoals,
                                label: "Goals",
                              ),
                            ],
                          ),
                        ],
                      ),
                      Positioned(
                        top: 25,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 1,
                          margin: const EdgeInsets.symmetric(horizontal: 30),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF888888),
                                Color(0xFF1D1F1F),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 25,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 1,
                          color: const Color(0xFF2C2C2C),
                        ),
                      ),
                      Positioned(
                        left: 30,
                        top: 0,
                        bottom: 0,
                        child: Container(
                          width: 1,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFF747474),
                                Color(0xFF222424),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 30,
                        top: 0,
                        bottom: 0,
                        child: Container(
                          width: 1,
                          color: const Color(0xFF2C2C2C),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final int count;
  final String label;

  const _StatItem({
    required this.icon,
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          size: 14,
          color: Colors.white,
        ),
        const SizedBox(height: 2),
        Text(
          count.toString(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 8,
            color: Color(0xFF888888),
          ),
        ),
      ],
    );
  }
}