import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/task_model.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/tasks_provider.dart';

class TaskCard extends ConsumerStatefulWidget {
  final TaskModel task;

  const TaskCard({super.key, required this.task});

  @override
  ConsumerState<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends ConsumerState<TaskCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _checkAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    
    if (widget.task.isCompleted) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleTask() {
    if (widget.task.isCompleted) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }
    ref.read(tasksProvider.notifier).toggleTaskCompletion(widget.task.id);
  }

  Color _getPriorityColor() {
    switch (widget.task.priority) {
      case 'high':
        return const Color(0xFFEC5800);
      case 'low':
        return const Color(0xFF4CAF50);
      default:
        return const Color(0xFFFF9800);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GestureDetector(
        onTap: _toggleTask,
        child: Row(
          children: [
            // Animated Checkbox
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 16),
              child: Stack(
                children: [
                  // Border
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: _getPriorityColor(),
                        width: 2,
                      ),
                    ),
                  ),
                  // Animated SVG Path
                  AnimatedBuilder(
                    animation: _checkAnimation,
                    builder: (context, child) {
                      return CustomPaint(
                        size: const Size(32, 32),
                        painter: SpiralCheckPainter(
                          progress: _checkAnimation.value,
                          color: _getPriorityColor(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            // Task Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.task.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: widget.task.isCompleted 
                          ? AppColors.textTertiary 
                          : _getPriorityColor(),
                      decoration: widget.task.isCompleted 
                          ? TextDecoration.lineThrough 
                          : null,
                    ),
                  ),
                  if (widget.task.description != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      widget.task.description!,
                      style: TextStyle(
                        fontSize: 14,
                        color: widget.task.isCompleted 
                            ? AppColors.textTertiary 
                            : AppColors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            
            // Delete Button
            IconButton(
              onPressed: () {
                ref.read(tasksProvider.notifier).deleteTask(widget.task.id);
              },
              icon: const Icon(
                Icons.delete_outline,
                color: AppColors.error,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SpiralCheckPainter extends CustomPainter {
  final double progress;
  final Color color;

  SpiralCheckPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    
    // Simplified spiral path based on the SVG
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    
    // Create a spiral-like path
    path.moveTo(centerX - 8, centerY - 2);
    path.quadraticBezierTo(centerX - 4, centerY + 4, centerX, centerY);
    path.quadraticBezierTo(centerX + 4, centerY - 4, centerX + 8, centerY - 8);
    
    final pathMetrics = path.computeMetrics();
    final pathMetric = pathMetrics.first;
    final extractedPath = pathMetric.extractPath(0, pathMetric.length * progress);
    
    canvas.drawPath(extractedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is SpiralCheckPainter && oldDelegate.progress != progress;
  }
}