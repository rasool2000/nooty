import 'package:hive/hive.dart';

part 'reminder.g.dart';

@HiveType(typeId: 0)
class Reminder extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String notes;

  @HiveField(3)
  ReminderCategory category;

  @HiveField(4)
  DateTime time;

  @HiveField(5)
  List<int> repeatDays;

  @HiveField(6)
  bool isActive;

  @HiveField(7)
  String? quantity;

  @HiveField(8)
  List<DateTime>? medicineTimes;

  @HiveField(9)
  DateTime createdAt;

  @HiveField(10)
  List<DateTime> completedDates;

  Reminder({
    required this.id,
    required this.name,
    required this.notes,
    required this.category,
    required this.time,
    required this.repeatDays,
    this.isActive = true,
    this.quantity,
    this.medicineTimes,
    required this.createdAt,
    List<DateTime>? completedDates,
  }) : completedDates = completedDates ?? [];
}

@HiveType(typeId: 1)
enum ReminderCategory {
  @HiveField(0)
  water,
  @HiveField(1)
  medicine,
  @HiveField(2)
  work,
  @HiveField(3)
  physicalThings,
  @HiveField(4)
  study,
  @HiveField(5)
  events,
}

extension ReminderCategoryExtension on ReminderCategory {
  String get emoji {
    switch (this) {
      case ReminderCategory.water:
        return '💧';
      case ReminderCategory.medicine:
        return '💊';
      case ReminderCategory.work:
        return '💼';
      case ReminderCategory.physicalThings:
        return '📦';
      case ReminderCategory.study:
        return '📚';
      case ReminderCategory.events:
        return '🎉';
    }
  }

  String get name {
    switch (this) {
      case ReminderCategory.water:
        return 'water';
      case ReminderCategory.medicine:
        return 'medicine';
      case ReminderCategory.work:
        return 'work';
      case ReminderCategory.physicalThings:
        return 'physical_things';
      case ReminderCategory.study:
        return 'study';
      case ReminderCategory.events:
        return 'events';
    }
  }
}