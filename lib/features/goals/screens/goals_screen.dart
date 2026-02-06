import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/fancy_button.dart';
import '../../../core/widgets/custom_text_input.dart';
import '../providers/goals_provider.dart';
import '../widgets/goal_card.dart';

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    final activeGoals = goals.where((g) => !g.isCompleted).toList();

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
                      'assets/lottie/goals.json',
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.flag, size: 80, color: AppColors.metallicGold);
                      },
                    ),
                  ),
                ),
                
                // Add Goal Section
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _AddGoalForm(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                
                // Goals List
                if (activeGoals.isEmpty)
                  const _EmptyState(),
                
                if (activeGoals.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(
                      'My Goals',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.metallicGold,
                      ),
                    ),
                  ),
                
                ...activeGoals.map((goal) => GoalCard(goal: goal)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddGoalForm extends ConsumerStatefulWidget {
  @override
  ConsumerState<_AddGoalForm> createState() => _AddGoalFormState();
}

class _AddGoalFormState extends ConsumerState<_AddGoalForm> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _addGoal() {
    if (_nameController.text.isNotEmpty) {
      ref.read(goalsProvider.notifier).addGoal(
        title: _nameController.text,
        description: _descController.text.isNotEmpty ? _descController.text : null,
        targetDate: DateTime.now().add(const Duration(days: 30)),
      );
      
      _nameController.clear();
      _descController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextInput(
          placeholder: 'Enter goal name...',
          controller: _nameController,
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
            text: 'Add Goal',
            onPressed: _addGoal,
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
            Icons.flag_outlined,
            size: 80,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: 24),
          Text(
            'No Goals Set',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first goal above',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}