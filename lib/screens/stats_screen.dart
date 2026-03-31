// lib/screens/stats_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../providers/task_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Your Progress', style: AppTextStyles.heading2),
      ),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          final completed = taskProvider.completedTasksCount;
          final total = taskProvider.totalTasksCount;
          final successRate = total == 0 ? 0 : ((completed / total) * 100).toInt();

          // প্রতিটি টাস্ক কমপ্লিট করার জন্য ১০ পয়েন্ট (Demo calculation)
          final totalPoints = completed * 10;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Overview', style: AppTextStyles.heading2),
                const SizedBox(height: 16),

                // Stats Grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                  children: [
                    _buildStatCard(
                      title: 'Total Points',
                      value: '$totalPoints',
                      icon: Icons.stars_rounded,
                      color: AppColors.warning,
                    ),
                    _buildStatCard(
                      title: 'Tasks Done',
                      value: '$completed',
                      icon: Icons.check_circle_outline,
                      color: AppColors.success,
                    ),
                    _buildStatCard(
                      title: 'Current Streak',
                      value: '3 Days', // Demo static value for now
                      icon: Icons.local_fire_department,
                      color: AppColors.error,
                    ),
                    _buildStatCard(
                      title: 'Success Rate',
                      value: '$successRate%',
                      icon: Icons.pie_chart_outline,
                      color: AppColors.primary,
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Weekly Progress Section
                Text('Weekly Activity', style: AppTextStyles.heading2),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.bar_chart_rounded, size: 80, color: AppColors.textLight),
                      const SizedBox(height: 16),
                      Text(
                        'Keep completing tasks to see your weekly chart here!',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium,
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

  // Reusable Stat Card Widget
  Widget _buildStatCard({required String title, required String value, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 24),
              ),
            ],
          ),
          const Spacer(),
          Text(value, style: AppTextStyles.heading2.copyWith(fontSize: 24)),
          const SizedBox(height: 4),
          Text(title, style: AppTextStyles.caption.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}