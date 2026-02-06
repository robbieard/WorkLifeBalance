import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/fancy_button.dart';
import '../../../core/widgets/custom_text_input.dart';
import '../providers/tasks_provider.dart';
import '../widgets/task_card.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final pendingTasks = tasks.where((t) => !t.isCompleted).toList();
    final completedTasks = tasks.where((t) => t.isCompleted).toList();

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
                      'assets/lottie/tasks.json',
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.task_alt, size: 80, color: AppColors.metallicGold);
                      },
                    ),
                  ),
                ),
                
                // Add Task Section
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _AddTaskForm(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                
                // Tasks List
                if (pendingTasks.isEmpty && completedTasks.isEmpty)
                  const _EmptyState(),
                
                if (pendingTasks.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(
                      'Pending Tasks',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.metallicGold,
                      ),
                    ),
                  ),
                
                ...pendingTasks.map((task) => TaskCard(task: task)),
                
                if (completedTasks.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(
                      'Completed Tasks',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                
                ...completedTasks.map((task) => TaskCard(task: task)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddTaskForm extends ConsumerStatefulWidget {
  @override
  ConsumerState<_AddTaskForm> createState() => _AddTaskFormState();
}

class _AddTaskFormState extends ConsumerState<_AddTaskForm> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedPriority = 'medium';

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _addTask() {
    if (_titleController.text.isNotEmpty) {
      ref.read(tasksProvider.notifier).addTask(
        title: _titleController.text,
        description: _descController.text.isNotEmpty ? _descController.text : null,
        priority: _selectedPriority,
      );
      _titleController.clear();
      _descController.clear();
      setState(() => _selectedPriority = 'medium');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextInput(
          placeholder: 'Enter task title...',
          controller: _titleController,
        ),
        CustomTextInput(
          placeholder: 'Enter description (optional)...',
          controller: _descController,
          maxLines: 2,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _selectedPriority,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF252525),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
                dropdownColor: const Color(0xFF353535),
                style: const TextStyle(color: Color(0xFFE8E8E8)),
                items: const [
                  DropdownMenuItem(value: 'high', child: Text('High Priority')),
                  DropdownMenuItem(value: 'medium', child: Text('Medium Priority')),
                  DropdownMenuItem(value: 'low', child: Text('Low Priority')),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _selectedPriority = value);
                },
              ),
            ),
            const SizedBox(width: 16),
            FancyButton(
              text: 'Add Task',
              onPressed: _addTask,
            ),
          ],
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
            Icons.task_alt,
            size: 80,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: 24),
          Text(
            'No Tasks Yet',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first task above',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}