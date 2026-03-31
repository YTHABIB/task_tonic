// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../providers/task_provider.dart';
import '../widgets/home/progress_card.dart';
import '../widgets/home/task_card.dart';
import 'add_task_screen.dart';
import 'calendar_screen.dart';
import 'profile_screen.dart';
import 'stats_screen.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<TaskProvider>(
          builder: (context, taskProvider, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Header Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hi, Ahsan! 👋', style: AppTextStyles.heading1),
                          // --- রিয়েল টাইম ডেট এখানে অ্যাড করা হলো ---
                          Text(
                            DateFormat('EEEE, MMM d, yyyy').format(DateTime.now()), // Example: Tuesday, Mar 31, 2026
                            style: AppTextStyles.bodyMedium,
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star_rounded, color: AppColors.warning, size: 20),
                            const SizedBox(width: 4),
                            Text('450', style: AppTextStyles.bodyLarge.copyWith(color: AppColors.warning)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Progress Card
                  ProgressCard(
                    completed: taskProvider.completedTasksCount,
                    total: taskProvider.totalTasksCount,
                    percentage: taskProvider.progressPercentage,
                  ),
                  const SizedBox(height: 30),

                  // Task List Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Today's Tasks", style: AppTextStyles.heading2),
                      Text('${taskProvider.totalTasksCount}/6', style: AppTextStyles.bodyMedium),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Task List
                  Expanded(
                    child: taskProvider.tasks.isEmpty
                        ? Center(
                      child: Text(
                        "No tasks yet. Enjoy your day! 🌟",
                        style: AppTextStyles.bodyMedium,
                      ),
                    )
                        : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: taskProvider.tasks.length,
                      itemBuilder: (context, index) {
                        final task = taskProvider.tasks[index];
                        return TaskCard(
                          task: task,
                          onToggle: () => taskProvider.toggleTaskCompletion(task.id),
                          onDelete: () => taskProvider.removeTask(task.id),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),

      // Add Task Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add Task স্ক্রিনে যাওয়ার নেভিগেশন
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),

      // Custom Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textLight,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const CalendarScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const StatsScreen()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}