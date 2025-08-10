import '../models/reminder.dart';
import 'storage_service.dart';

class AIService {
  static List<String> getSuggestions(ReminderCategory category) {
    final reminders = StorageService.getAllReminders()
        .where((r) => r.category == category)
        .toList();

    switch (category) {
      case ReminderCategory.water:
        return _getWaterSuggestions(reminders);
      case ReminderCategory.medicine:
        return _getMedicineSuggestions(reminders);
      case ReminderCategory.work:
        return _getWorkSuggestions(reminders);
      case ReminderCategory.study:
        return _getStudySuggestions(reminders);
      default:
        return _getGeneralSuggestions(reminders);
    }
  }

  static DateTime? suggestOptimalTime(ReminderCategory category) {
    final reminders = StorageService.getAllReminders()
        .where((r) => r.category == category && r.completedDates.isNotEmpty)
        .toList();

    if (reminders.isEmpty) return null;

    final completionTimes = <int>[];
    for (final reminder in reminders) {
      for (final completion in reminder.completedDates) {
        completionTimes.add(completion.hour);
      }
    }

    if (completionTimes.isEmpty) return null;

    completionTimes.sort();
    final medianHour = completionTimes[completionTimes.length ~/ 2];
    
    return DateTime.now().copyWith(
      hour: medianHour,
      minute: 0,
      second: 0,
      millisecond: 0,
    );
  }

  static List<String> _getWaterSuggestions(List<Reminder> reminders) {
    if (reminders.isEmpty) {
      return [
        'Start with 8 glasses a day',
        'Drink water every 2 hours',
        'Morning hydration is key',
      ];
    }

    final avgQuantity = _calculateAverageQuantity(reminders);
    return [
      'You usually drink ${avgQuantity}ml',
      'Try increasing by 100ml',
      'Best time: ${_getMostCommonTime(reminders)}',
    ];
  }

  static List<String> _getMedicineSuggestions(List<Reminder> reminders) {
    return [
      'Take with food if needed',
      'Set multiple daily doses',
      'Don\'t skip doses',
    ];
  }

  static List<String> _getWorkSuggestions(List<Reminder> reminders) {
    return [
      'Break tasks into smaller parts',
      'Use Pomodoro technique',
      'Schedule during peak hours',
    ];
  }

  static List<String> _getStudySuggestions(List<Reminder> reminders) {
    return [
      'Study in 25-minute blocks',
      'Review before sleep',
      'Morning study is effective',
    ];
  }

  static List<String> _getGeneralSuggestions(List<Reminder> reminders) {
    return [
      'Consistency is key',
      'Start small and build habits',
      'Track your progress',
    ];
  }

  static String _calculateAverageQuantity(List<Reminder> reminders) {
    final quantities = reminders
        .where((r) => r.quantity != null)
        .map((r) => r.quantity!)
        .toList();

    if (quantities.isEmpty) return '250';

    final numericQuantities = quantities
        .map((q) => int.tryParse(q.replaceAll(RegExp(r'[^0-9]'), '')) ?? 250)
        .toList();

    final average = numericQuantities.reduce((a, b) => a + b) / numericQuantities.length;
    return average.round().toString();
  }

  static String _getMostCommonTime(List<Reminder> reminders) {
    final hours = reminders.map((r) => r.time.hour).toList();
    if (hours.isEmpty) return '9:00 AM';

    final hourCounts = <int, int>{};
    for (final hour in hours) {
      hourCounts[hour] = (hourCounts[hour] ?? 0) + 1;
    }

    final mostCommonHour = hourCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    final period = mostCommonHour >= 12 ? 'PM' : 'AM';
    final displayHour = mostCommonHour > 12 ? mostCommonHour - 12 : mostCommonHour;
    return '$displayHour:00 $period';
  }
}