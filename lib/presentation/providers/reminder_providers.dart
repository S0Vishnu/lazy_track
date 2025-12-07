import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/remote/firestore_reminder_datasource.dart';
import '../../data/repositories/reminder_repository.dart';
import '../../domain/entities/reminder.dart';

/// Reminder repository provider
final reminderRepositoryProvider = Provider<ReminderRepository>((ref) {
  return ReminderRepository(
    remoteDatasource: FirestoreReminderDatasource(),
  );
});

/// Reminders stream provider for a user
final remindersStreamProvider = StreamProvider.family<List<Reminder>, String>((ref, userId) {
  final repository = ref.watch(reminderRepositoryProvider);
  return repository.remindersStream(userId);
});

/// Upcoming reminders provider
final upcomingRemindersProvider = FutureProvider.family<List<Reminder>, String>((ref, userId) async {
  final repository = ref.watch(reminderRepositoryProvider);
  final result = await repository.getUpcomingReminders(userId, limit: 10);
  if (result.failure != null) {
    throw Exception(result.failure!.message);
  }
  return result.reminders ?? [];
});

