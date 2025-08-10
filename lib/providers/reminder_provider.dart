import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/reminder.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class ReminderNotifier extends StateNotifier<List<Reminder>> {
  ReminderNotifier() : super([]) {
    loadReminders();
  }

  void loadReminders() {
    state = StorageService.getAllReminders();
  }

  Future<void> addReminder(Reminder reminder) async {
    await StorageService.saveReminder(reminder);
    await NotificationService.scheduleReminder(reminder);
    state = [...state, reminder];
  }

  Future<void> updateReminder(Reminder reminder) async {
    await StorageService.saveReminder(reminder);
    await NotificationService.cancelReminder(reminder.id);
    if (reminder.isActive) {
      await NotificationService.scheduleReminder(reminder);
    }
    
    state = [
      for (final r in state)
        if (r.id == reminder.id) reminder else r,
    ];
  }

  Future<void> deleteReminder(String id) async {
    await StorageService.deleteReminder(id);
    await NotificationService.cancelReminder(id);
    state = state.where((r) => r.id != id).toList();
  }

  Future<void> toggleReminder(String id) async {
    final reminder = state.firstWhere((r) => r.id == id);
    final updatedReminder = Reminder(
      id: reminder.id,
      name: reminder.name,
      notes: reminder.notes,
      category: reminder.category,
      time: reminder.time,
      repeatDays: reminder.repeatDays,
      isActive: !reminder.isActive,
      quantity: reminder.quantity,
      medicineTimes: reminder.medicineTimes,
      createdAt: reminder.createdAt,
      completedDates: reminder.completedDates,
    );
    
    await updateReminder(updatedReminder);
  }

  Future<void> markCompleted(String id) async {
    final reminder = state.firstWhere((r) => r.id == id);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    if (!reminder.completedDates.any((date) => 
        date.year == today.year && 
        date.month == today.month && 
        date.day == today.day)) {
      
      final updatedReminder = Reminder(
        id: reminder.id,
        name: reminder.name,
        notes: reminder.notes,
        category: reminder.category,
        time: reminder.time,
        repeatDays: reminder.repeatDays,
        isActive: reminder.isActive,
        quantity: reminder.quantity,
        medicineTimes: reminder.medicineTimes,
        createdAt: reminder.createdAt,
        completedDates: [...reminder.completedDates, now],
      );
      
      await updateReminder(updatedReminder);
    }
  }

  List<Reminder> getRemindersByCategory(ReminderCategory category) {
    return state.where((r) => r.category == category).toList();
  }

  int getTotalReminders() => state.length;

  int getCompletedToday() {
    final today = DateTime.now();
    return state.where((r) => r.completedDates.any((date) =>
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day)).length;
  }
}

final reminderProvider = StateNotifierProvider<ReminderNotifier, List<Reminder>>(
  (ref) => ReminderNotifier(),
);