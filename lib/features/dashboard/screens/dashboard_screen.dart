import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/photo_frame.dart';
import 'stats_card.dart';
import 'dark_calendar_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100), // Space for floating navbar
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Lottie Animation at the top
              Center(
                child: SizedBox(
                  height: 200,
                  child: Lottie.asset(
                    'assets/lottie/worklifebalance.json',
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.work_outline, size: 100, color: AppColors.metallicGold);
                    },
                  ),
                ),
              ),

              // Welcome Text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Photo Frame
                    
                    Text(
                      "Welcome Back,",
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                    Text(
                      "Robbie Ardana",
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: AppColors.metallicGold,
                          ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Calendar Card
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Schedule",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Center(child: DarkCalendarCard()),

              const SizedBox(height: 30),

              // Stats Card
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Overview",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Center(child: StatsCard()),
            ],
          ),
        ),
      ),
    );
  }
}