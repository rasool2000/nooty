import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/reminder_provider.dart';
import '../models/reminder.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = ref.watch(reminderProvider);
    final reminderNotifier = ref.read(reminderProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text('statistics'.tr()),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildOverviewCards(context, reminderNotifier),
          const SizedBox(height: 24),
          _buildCategoryChart(context, reminders),
          const SizedBox(height: 24),
          _buildWeeklyProgress(context, reminders),
        ],
      ),
    );
  }

  Widget _buildOverviewCards(BuildContext context, ReminderNotifier notifier) {
    return Row(
      children: [
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications,
                    size: 32,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notifier.getTotalReminders().toString(),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    'total_reminders'.tr(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 32,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notifier.getCompletedToday().toString(),
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    'completed_today'.tr(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChart(BuildContext context, List<Reminder> reminders) {
    if (reminders.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text('no_reminders'.tr()),
          ),
        ),
      );
    }

    final categoryData = <ReminderCategory, int>{};
    for (final reminder in reminders) {
      categoryData[reminder.category] = (categoryData[reminder.category] ?? 0) + 1;
    }

    final sections = categoryData.entries.map((entry) {
      final category = entry.key;
      final count = entry.value;
      final percentage = (count / reminders.length) * 100;

      return PieChartSectionData(
        value: count.toDouble(),
        title: '${percentage.toInt()}%',
        color: _getCategoryColor(category),
        radius: 60,
      );
    }).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category Distribution',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: sections,
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...categoryData.entries.map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: _getCategoryColor(entry.key),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${entry.key.emoji} ${entry.key.name.tr()}'),
                  const Spacer(),
                  Text('${entry.value}'),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyProgress(BuildContext context, List<Reminder> reminders) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekData = <int, int>{};

    for (int i = 0; i < 7; i++) {
      final day = weekStart.add(Duration(days: i));
      int completedCount = 0;

      for (final reminder in reminders) {
        completedCount += reminder.completedDates.where((date) =>
          date.year == day.year &&
          date.month == day.month &&
          date.day == day.day
        ).length;
      }

      weekData[i] = completedCount;
    }

    final spots = weekData.entries.map((entry) =>
      FlSpot(entry.key.toDouble(), entry.value.toDouble())
    ).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'weekly_stats'.tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                          return Text(days[value.toInt()]);
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: Theme.of(context).colorScheme.primary,
                      barWidth: 3,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(ReminderCategory category) {
    switch (category) {
      case ReminderCategory.water:
        return Colors.blue;
      case ReminderCategory.medicine:
        return Colors.red;
      case ReminderCategory.work:
        return Colors.orange;
      case ReminderCategory.physicalThings:
        return Colors.brown;
      case ReminderCategory.study:
        return Colors.green;
      case ReminderCategory.events:
        return Colors.purple;
    }
  }
}