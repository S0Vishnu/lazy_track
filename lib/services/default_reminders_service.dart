import '../presentation/providers/reminder_providers.dart';
import 'preset_reminder_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Service to handle default reminders for new users
class DefaultRemindersService {
  /// Check if user has any reminders and create defaults if they don't
  static Future<void> initializeDefaultReminders(
    WidgetRef ref,
    String userId,
  ) async {
    try {
      final repository = ref.read(reminderRepositoryProvider);
      final remindersResult = await repository.getReminders(userId);

      // If user has no reminders, create default ones
      if (remindersResult.reminders == null || remindersResult.reminders!.isEmpty) {
        final presetService = PresetReminderService(repository);
        await presetService.createDefaultReminders(userId);
      }
    } catch (e) {
      // Silently fail - user can add reminders manually
      // In production, you might want to log this
      print('Failed to initialize default reminders: $e');
    }
  }
}

