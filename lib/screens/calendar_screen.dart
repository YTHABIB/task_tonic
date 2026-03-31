// lib/screens/calendar_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _focusedDate;
  final DateTime _today = DateTime.now();

  @override
  void initState() {
    super.initState();
    // শুরুতে বর্তমান মাস দেখাবে
    _focusedDate = DateTime(_today.year, _today.month, 1);
  }

  // আগের মাসে যাওয়ার ফাংশন
  void _previousMonth() {
    setState(() {
      _focusedDate = DateTime(_focusedDate.year, _focusedDate.month - 1, 1);
    });
  }

  // পরের মাসে যাওয়ার ফাংশন
  void _nextMonth() {
    setState(() {
      _focusedDate = DateTime(_focusedDate.year, _focusedDate.month + 1, 1);
    });
  }

  // একটি মাসে কতগুলো দিন আছে তা বের করার লজিক
  int _getDaysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  // মাসের ১ তারিখ সপ্তাহের কোন দিনে পড়েছে (Sunday=0, Monday=1...)
  int _getFirstDayOffset(int year, int month) {
    // ফ্লাটারে weekday রিটার্ন করে 1 (Monday) থেকে 7 (Sunday).
    // আমরা Sunday কে 0 বানাতে চাই।
    return DateTime(year, month, 1).weekday % 7;
  }

  @override
  Widget build(BuildContext context) {
    final int daysInMonth = _getDaysInMonth(_focusedDate.year, _focusedDate.month);
    final int firstDayOffset = _getFirstDayOffset(_focusedDate.year, _focusedDate.month);
    final String currentMonthYear = DateFormat('MMMM yyyy').format(_focusedDate);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Calendar', style: AppTextStyles.heading2),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Calendar Header (Dynamic Month & Year)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(currentMonthYear, style: AppTextStyles.heading2),
                Row(
                  children: [
                    IconButton(icon: const Icon(Icons.chevron_left), onPressed: _previousMonth),
                    IconButton(icon: const Icon(Icons.chevron_right), onPressed: _nextMonth),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Days of the week
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                  .map((day) => Text(day, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)))
                  .toList(),
            ),
            const SizedBox(height: 16),

            // Dynamic Calendar Grid
            Expanded(
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                // মোট আইটেম হবে = মাসের দিন সংখ্যা + যে কয়দিন ফাঁকা থাকবে (Offset)
                itemCount: daysInMonth + firstDayOffset,
                itemBuilder: (context, index) {
                  // ১ তারিখের আগের ঘরগুলো ফাঁকা থাকবে
                  if (index < firstDayOffset) {
                    return const SizedBox.shrink();
                  }

                  final day = index - firstDayOffset + 1;

                  // চেক করা হচ্ছে এটি আজকের দিন কিনা
                  final isToday = _today.year == _focusedDate.year &&
                      _today.month == _focusedDate.month &&
                      _today.day == day;

                  // ডেমো ডেটা: চেক করা হচ্ছে এই দিনে কোনো টাস্ক কমপ্লিট হয়েছে কিনা
                  // (ভবিষ্যতে এটি ডাটাবেস থেকে আসবে)
                  final hasCompletedTasks = day % 4 == 0 && !isToday && day < _today.day;

                  return Container(
                    decoration: BoxDecoration(
                      color: isToday
                          ? AppColors.primary
                          : (hasCompletedTasks ? AppColors.success.withOpacity(0.1) : Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      border: isToday ? null : Border.all(color: Colors.grey.shade200),
                    ),
                    child: Center(
                      child: Text(
                        '$day',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: isToday
                              ? Colors.white
                              : (hasCompletedTasks ? AppColors.success : AppColors.textDark),
                          fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Upcoming reminder section (Static for now)
            const SizedBox(height: 24),
            Text('Upcoming', style: AppTextStyles.heading2),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.event_note, color: AppColors.primary, size: 30),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Project Deadline', style: AppTextStyles.bodyLarge),
                        Text('Tomorrow at 10:00 AM', style: AppTextStyles.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}