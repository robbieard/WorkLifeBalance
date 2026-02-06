import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';

class DarkCalendarCard extends StatelessWidget {
  const DarkCalendarCard({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final weekDays = _getWeekDays(now);
    
    return Container(
      constraints: const BoxConstraints(maxWidth: 380),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowGold,
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Schedule",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.metallicGold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Text(
                      DateFormat('MMM').format(now),
                      style: const TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.keyboard_arrow_down, 
                      size: 18, 
                      color: AppColors.textPrimary,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // today info
          Row(
            children: [
              const Icon(
                Icons.today, 
                size: 16, 
                color: AppColors.metallicGold,
              ),
              const SizedBox(width: 8),
              Text(
                "Today - ${DateFormat('EEEE, MMM d').format(now)}",
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // date nav
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: weekDays.map((date) => _DayItem(
                    day: DateFormat('E').format(date),
                    date: DateFormat('d').format(date),
                    active: _isSameDay(date, now),
                  )).toList(),
                ),
                const SizedBox(height: 12),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    const Positioned.fill(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28),
                        child: Divider(
                          color: AppColors.border,
                          thickness: 1.5,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        7,
                        (index) => Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _isSameDay(weekDays[index], now)
                                ? AppColors.metallicGold
                                : AppColors.border,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<DateTime> _getWeekDays(DateTime date) {
    final startOfWeek = date.subtract(Duration(days: date.weekday - 1));
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }
}

class _DayItem extends StatelessWidget {
  final String day;
  final String date;
  final bool active;

  const _DayItem({
    required this.day,
    required this.date,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = active ? AppColors.metallicGold : Colors.transparent;
    final textColor = active ? AppColors.primaryBlack : AppColors.textPrimary;

    return Column(
      children: [
        Container(
          width: 40,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Text(
            date,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
        Container(
          width: 40,
          height: 20,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          child: Text(
            day,
            style: TextStyle(
              fontSize: 11, 
              color: active ? AppColors.primaryBlack : AppColors.textTertiary,
            ),
          ),
        ),
      ],
    );
  }
}