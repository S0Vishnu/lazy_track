import 'package:equatable/equatable.dart';

/// Reminder repeat types
enum RepeatType {
  none,
  daily,
  weekly,
  monthly,
  yearly,
}

/// Reminder completion status
enum ReminderStatus {
  pending,
  completed,
  skipped,
}

/// Reminder entity
class Reminder extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final DateTime date;
  final DateTime time;
  final RepeatType repeatType;
  final List<int>? daysOfWeek; // 1-7 (Monday-Sunday)
  final int? dayOfMonth; // 1-31
  final int? monthOfYear; // 1-12
  final bool notificationEnabled;
  final int remindBeforeMinutes;
  final bool isActive;
  final ReminderStatus status;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Reminder({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.date,
    required this.time,
    this.repeatType = RepeatType.none,
    this.daysOfWeek,
    this.dayOfMonth,
    this.monthOfYear,
    this.notificationEnabled = true,
    this.remindBeforeMinutes = 5,
    this.isActive = true,
    this.status = ReminderStatus.pending,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Get the next occurrence date/time for this reminder
  DateTime? getNextOccurrence() {
    final now = DateTime.now();
    final reminderDateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    switch (repeatType) {
      case RepeatType.none:
        return reminderDateTime.isAfter(now) ? reminderDateTime : null;
      case RepeatType.daily:
        var next = reminderDateTime;
        while (next.isBefore(now)) {
          next = next.add(const Duration(days: 1));
        }
        return next;
      case RepeatType.weekly:
        if (daysOfWeek == null || daysOfWeek!.isEmpty) return null;
        var next = reminderDateTime;
        while (next.isBefore(now) || !daysOfWeek!.contains(next.weekday)) {
          next = next.add(const Duration(days: 1));
        }
        return next;
      case RepeatType.monthly:
        if (dayOfMonth == null) return null;
        var next = DateTime(now.year, now.month, dayOfMonth!, time.hour, time.minute);
        if (next.isBefore(now)) {
          next = DateTime(now.year, now.month + 1, dayOfMonth!, time.hour, time.minute);
        }
        return next;
      case RepeatType.yearly:
        if (monthOfYear == null || dayOfMonth == null) return null;
        var next = DateTime(now.year, monthOfYear!, dayOfMonth!, time.hour, time.minute);
        if (next.isBefore(now)) {
          next = DateTime(now.year + 1, monthOfYear!, dayOfMonth!, time.hour, time.minute);
        }
        return next;
    }
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        description,
        date,
        time,
        repeatType,
        daysOfWeek,
        dayOfMonth,
        monthOfYear,
        notificationEnabled,
        remindBeforeMinutes,
        isActive,
        status,
        completedAt,
        createdAt,
        updatedAt,
      ];
}

