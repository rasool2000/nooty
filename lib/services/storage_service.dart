import 'package:hive_flutter/hive_flutter.dart';
import '../models/reminder.dart';

class StorageService {
  static const String _remindersBox = 'reminders';
  static const String _settingsBox = 'settings';

  static Future<void> initialize() async {
    await Hive.initFlutter();
    
    Hive.registerAdapter(ReminderAdapter());
    Hive.registerAdapter(ReminderCategoryAdapter());
    
    await Hive.openBox<Reminder>(_remindersBox);
    await Hive.openBox(_settingsBox);
  }

  static Box<Reminder> get remindersBox => Hive.box<Reminder>(_remindersBox);
  static Box get settingsBox => Hive.box(_settingsBox);

  static Future<void> saveReminder(Reminder reminder) async {
    await remindersBox.put(reminder.id, reminder);
  }

  static Future<void> deleteReminder(String id) async {
    await remindersBox.delete(id);
  }

  static List<Reminder> getAllReminders() {
    return remindersBox.values.toList();
  }

  static Reminder? getReminder(String id) {
    return remindersBox.get(id);
  }

  static Future<void> saveSetting(String key, dynamic value) async {
    await settingsBox.put(key, value);
  }

  static T? getSetting<T>(String key, [T? defaultValue]) {
    return settingsBox.get(key, defaultValue: defaultValue) as T?;
  }
}