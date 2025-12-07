import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../../domain/entities/reminder.dart';
import '../../domain/repositories/reminder_repository_interface.dart';
import '../datasources/remote/firestore_reminder_datasource.dart';

/// Reminder repository implementation
class ReminderRepository implements ReminderRepositoryInterface {
  final FirestoreReminderDatasource _remoteDatasource;

  ReminderRepository({
    required FirestoreReminderDatasource remoteDatasource,
  }) : _remoteDatasource = remoteDatasource;

  @override
  Future<({Failure? failure, List<Reminder>? reminders})> getReminders(String userId) async {
    try {
      final reminders = await _remoteDatasource.getReminders(userId);
      return (failure: null, reminders: reminders);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), reminders: null);
    }
  }

  @override
  Future<({Failure? failure, Reminder? reminder})> getReminderById(
    String userId,
    String reminderId,
  ) async {
    try {
      final reminder = await _remoteDatasource.getReminderById(userId, reminderId);
      return (failure: null, reminder: reminder);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), reminder: null);
    }
  }

  @override
  Future<({Failure? failure, Reminder? reminder})> createReminder(Reminder reminder) async {
    try {
      final created = await _remoteDatasource.createReminder(reminder);
      return (failure: null, reminder: created);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), reminder: null);
    }
  }

  @override
  Future<({Failure? failure, Reminder? reminder})> updateReminder(Reminder reminder) async {
    try {
      final updated = await _remoteDatasource.updateReminder(reminder);
      return (failure: null, reminder: updated);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), reminder: null);
    }
  }

  @override
  Future<Failure?> deleteReminder(String userId, String reminderId) async {
    try {
      await _remoteDatasource.deleteReminder(userId, reminderId);
      return null;
    } catch (e) {
      return _mapExceptionToFailure(e);
    }
  }

  @override
  Future<({Failure? failure, List<Reminder>? reminders})> getUpcomingReminders(
    String userId, {
    int limit = 10,
  }) async {
    try {
      final reminders = await _remoteDatasource.getUpcomingReminders(userId, limit: limit);
      return (failure: null, reminders: reminders);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), reminders: null);
    }
  }

  @override
  Stream<List<Reminder>> remindersStream(String userId) {
    return _remoteDatasource.remindersStream(userId);
  }

  Failure _mapExceptionToFailure(dynamic exception) {
    if (exception is NetworkException) {
      return NetworkFailure(exception.message);
    }
    if (exception is DataException) {
      return DataFailure(exception.message);
    }
    return DataFailure(exception.toString());
  }
}

