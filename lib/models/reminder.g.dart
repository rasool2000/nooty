// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ReminderAdapter extends TypeAdapter<Reminder> {
  @override
  final int typeId = 0;

  @override
  Reminder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Reminder(
      id: fields[0] as String,
      name: fields[1] as String,
      notes: fields[2] as String,
      category: fields[3] as ReminderCategory,
      time: fields[4] as DateTime,
      repeatDays: (fields[5] as List).cast<int>(),
      isActive: fields[6] as bool,
      quantity: fields[7] as String?,
      medicineTimes: (fields[8] as List?)?.cast<DateTime>(),
      createdAt: fields[9] as DateTime,
      completedDates: (fields[10] as List?)?.cast<DateTime>(),
    );
  }

  @override
  void write(BinaryWriter writer, Reminder obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.notes)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.time)
      ..writeByte(5)
      ..write(obj.repeatDays)
      ..writeByte(6)
      ..write(obj.isActive)
      ..writeByte(7)
      ..write(obj.quantity)
      ..writeByte(8)
      ..write(obj.medicineTimes)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.completedDates);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReminderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ReminderCategoryAdapter extends TypeAdapter<ReminderCategory> {
  @override
  final int typeId = 1;

  @override
  ReminderCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ReminderCategory.water;
      case 1:
        return ReminderCategory.medicine;
      case 2:
        return ReminderCategory.work;
      case 3:
        return ReminderCategory.physicalThings;
      case 4:
        return ReminderCategory.study;
      case 5:
        return ReminderCategory.events;
      default:
        return ReminderCategory.water;
    }
  }

  @override
  void write(BinaryWriter writer, ReminderCategory obj) {
    switch (obj) {
      case ReminderCategory.water:
        writer.writeByte(0);
        break;
      case ReminderCategory.medicine:
        writer.writeByte(1);
        break;
      case ReminderCategory.work:
        writer.writeByte(2);
        break;
      case ReminderCategory.physicalThings:
        writer.writeByte(3);
        break;
      case ReminderCategory.study:
        writer.writeByte(4);
        break;
      case ReminderCategory.events:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReminderCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
