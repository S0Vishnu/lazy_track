import 'package:uuid/uuid.dart';
import '../domain/entities/reminder.dart';
import '../domain/repositories/reminder_repository_interface.dart';
import '../core/constants/preset_reminders.dart';

/// Service for creating preset reminders
class PresetReminderService {
  final ReminderRepositoryInterface repository;
  final Uuid _uuid = const Uuid();

  PresetReminderService(this.repository);

  /// Create a reminder from a preset template
  Future<({String? error, Reminder? reminder})> createFromPreset({
    required String userId,
    required PresetReminder preset,
  }) async {
    final now = DateTime.now();
    final reminderDate = DateTime(now.year, now.month, now.day);
    final reminderTime = DateTime(now.year, now.month, now.day, preset.hour, preset.minute);

    // If the time has already passed today, set it for tomorrow
    final date = reminderTime.isBefore(now) 
        ? reminderDate.add(const Duration(days: 1))
        : reminderDate;

    final reminder = Reminder(
      id: _uuid.v4(),
      userId: userId,
      title: preset.title,
      description: preset.description,
      date: date,
      time: reminderTime,
      repeatType: preset.repeatType,
      notificationEnabled: true,
      remindBeforeMinutes: 5,
      isActive: true,
      status: ReminderStatus.pending,
      createdAt: now,
      updatedAt: now,
    );

    final result = await repository.createReminder(reminder);
    
    if (result.failure != null) {
      return (error: result.failure!.message, reminder: null);
    }

    return (error: null, reminder: result.reminder);
  }

  /// Create multiple reminders from presets
  Future<({int successCount, int failureCount, List<String> errors})> createMultipleFromPresets({
    required String userId,
    required List<PresetReminder> presets,
  }) async {
    int successCount = 0;
    int failureCount = 0;
    final List<String> errors = [];

    for (final preset in presets) {
      final result = await createFromPreset(userId: userId, preset: preset);
      if (result.error != null) {
        failureCount++;
        errors.add('${preset.title}: ${result.error}');
      } else {
        successCount++;
      }
    }

    return (successCount: successCount, failureCount: failureCount, errors: errors);
  }

  /// Create default preset reminders for a new user
  Future<({int successCount, int failureCount, List<String> errors})> createDefaultReminders(
    String userId,
  ) async {
    final defaultPresets = PresetReminders.getDefault();
    return await createMultipleFromPresets(
      userId: userId,
      presets: defaultPresets,
    );
  }
}

