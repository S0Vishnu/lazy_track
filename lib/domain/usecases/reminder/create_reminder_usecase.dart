import '../../repositories/reminder_repository_interface.dart';
import '../../entities/reminder.dart';

/// Use case for creating a reminder
class CreateReminderUseCase {
  final ReminderRepositoryInterface repository;

  CreateReminderUseCase(this.repository);

  Future<({String? error, Reminder? reminder})> call(Reminder reminder) async {
    final result = await repository.createReminder(reminder);

    if (result.failure != null) {
      return (error: result.failure!.message, reminder: null);
    }

    return (error: null, reminder: result.reminder);
  }
}

