import '../../core/error/failures.dart';
import '../entities/reminder.dart';

/// Reminder repository interface
abstract class ReminderRepositoryInterface {
  /// Get all reminders for a user
  Future<({Failure? failure, List<Reminder>? reminders})> getReminders(String userId);

  /// Get reminder by ID
  Future<({Failure? failure, Reminder? reminder})> getReminderById(
    String userId,
    String reminderId,
  );

  /// Create a new reminder
  Future<({Failure? failure, Reminder? reminder})> createReminder(Reminder reminder);

  /// Update an existing reminder
  Future<({Failure? failure, Reminder? reminder})> updateReminder(Reminder reminder);

  /// Delete a reminder
  Future<Failure?> deleteReminder(
    String userId,
    String reminderId,
  );

  /// Get upcoming reminders
  Future<({Failure? failure, List<Reminder>? reminders})> getUpcomingReminders(
    String userId, {
    int limit = 10,
  });

  /// Stream of reminders for real-time updates
  Stream<List<Reminder>> remindersStream(String userId);
}

