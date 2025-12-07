import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/reminder.dart';

/// Reminder data model with Firestore serialization
class ReminderModel extends Reminder {
  const ReminderModel({
    required super.id,
    required super.userId,
    required super.title,
    super.description,
    required super.date,
    required super.time,
    super.repeatType = RepeatType.none,
    super.daysOfWeek,
    super.dayOfMonth,
    super.monthOfYear,
    super.notificationEnabled = true,
    super.remindBeforeMinutes = 5,
    super.isActive = true,
    super.status = ReminderStatus.pending,
    super.completedAt,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create ReminderModel from Firestore document
  factory ReminderModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReminderModel(
      id: doc.id,
      userId: data['userId'] as String,
      title: data['title'] as String,
      description: data['description'] as String?,
      date: (data['date'] as Timestamp).toDate(),
      time: (data['time'] as Timestamp).toDate(),
      repeatType: RepeatType.values.firstWhere(
        (e) => e.name == data['repeatType'],
        orElse: () => RepeatType.none,
      ),
      daysOfWeek: data['daysOfWeek'] != null
          ? List<int>.from(data['daysOfWeek'] as List)
          : null,
      dayOfMonth: data['dayOfMonth'] as int?,
      monthOfYear: data['monthOfYear'] as int?,
      notificationEnabled: data['notificationEnabled'] as bool? ?? true,
      remindBeforeMinutes: data['remindBeforeMinutes'] as int? ?? 5,
      isActive: data['isActive'] as bool? ?? true,
      status: ReminderStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => ReminderStatus.pending,
      ),
      completedAt: data['completedAt'] != null
          ? (data['completedAt'] as Timestamp).toDate()
          : null,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  /// Convert ReminderModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'title': title,
      if (description != null) 'description': description,
      'date': Timestamp.fromDate(date),
      'time': Timestamp.fromDate(time),
      'repeatType': repeatType.name,
      if (daysOfWeek != null) 'daysOfWeek': daysOfWeek,
      if (dayOfMonth != null) 'dayOfMonth': dayOfMonth,
      if (monthOfYear != null) 'monthOfYear': monthOfYear,
      'notificationEnabled': notificationEnabled,
      'remindBeforeMinutes': remindBeforeMinutes,
      'isActive': isActive,
      'status': status.name,
      if (completedAt != null) 'completedAt': Timestamp.fromDate(completedAt!),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  /// Create ReminderModel from Reminder entity
  factory ReminderModel.fromEntity(Reminder reminder) {
    return ReminderModel(
      id: reminder.id,
      userId: reminder.userId,
      title: reminder.title,
      description: reminder.description,
      date: reminder.date,
      time: reminder.time,
      repeatType: reminder.repeatType,
      daysOfWeek: reminder.daysOfWeek,
      dayOfMonth: reminder.dayOfMonth,
      monthOfYear: reminder.monthOfYear,
      notificationEnabled: reminder.notificationEnabled,
      remindBeforeMinutes: reminder.remindBeforeMinutes,
      isActive: reminder.isActive,
      status: reminder.status,
      completedAt: reminder.completedAt,
      createdAt: reminder.createdAt,
      updatedAt: reminder.updatedAt,
    );
  }
}

