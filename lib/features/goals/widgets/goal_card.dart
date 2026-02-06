import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/goal_model.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/goals_provider.dart';

class GoalCard extends ConsumerStatefulWidget {
  final GoalModel goal;

  const GoalCard({super.key, required this.goal});

  @override
  ConsumerState<GoalCard> createState() => _GoalCardState();
}

class _GoalCardState extends ConsumerState<GoalCard> {
  late double _currentProgress;

  @override
  void initState() {
    super.initState();
    _currentProgress = widget.goal.progress.toDouble();
  }

  void _updateProgress(double value) {
    setState(() {
      _currentProgress = value;
    });
    ref.read(goalsProvider.notifier).updateProgress(widget.goal.id, value.round());
  }

  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Goal Title
            Text(
              widget.goal.title,
              style: const TextStyle(
                color: Color(0xFFFEFEFE),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Description
            if (widget.goal.description != null)
              Text(
                widget.goal.description!,
                style: const TextStyle(
                  color: Color(0xFF7E7E7E),
                  fontSize: 15,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            
            const SizedBox(height: 20),
            
            // Progress Text
            Text(
              'Progress: ${_currentProgress.round()}%',
              style: const TextStyle(
                color: Color(0xFFFEFEFE),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Custom Kawaii Slider
            SizedBox(
              height: 60,
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 32,
                  thumbShape: const KawaiiSliderThumb(),
                  overlayShape: SliderComponentShape.noOverlay,
                  activeTrackColor: const Color(0xFFfe8ce4),
                  inactiveTrackColor: const Color(0xFF333333),
                  thumbColor: const Color(0xFFfe8ce4),
                ),
                child: Slider(
                  value: _currentProgress,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  onChanged: _updateProgress,
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Completion Status
                if (_currentProgress >= 100)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4CAF50),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'COMPLETED',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFfe8ce4)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'IN PROGRESS',
                      style: TextStyle(
                        color: Color(0xFFfe8ce4),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                
                // Delete Button
                IconButton(
                  onPressed: () {
                    ref.read(goalsProvider.notifier).deleteGoal(widget.goal.id);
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

class KawaiiSliderThumb extends SliderComponentShape {
  const KawaiiSliderThumb();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(32, 32);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;
    final Paint paint = Paint()
      ..color = const Color(0xFFfe8ce4)
      ..style = PaintingStyle.fill;

    // Draw kawaii face
    canvas.drawCircle(center, 16, paint);
    
    // Eyes
    final Paint eyePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(center.translate(-6, -4), 3, eyePaint);
    canvas.drawCircle(center.translate(6, -4), 3, eyePaint);
    
    // Mouth
    final Paint mouthPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    canvas.drawArc(
      Rect.fromCenter(center: center.translate(0, 4), width: 8, height: 6),
      0,
      3.14159,
      false,
      mouthPaint,
    );
  }
}