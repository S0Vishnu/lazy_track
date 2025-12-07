/// App-wide constants
class AppConstants {
  // App Info
  static const String appName = 'Lazy Track';
  static const String appVersion = '1.0.0';

  // Password Requirements
  static const int minPasswordLength = 8;
  static const bool requireUppercase = true;
  static const bool requireLowercase = true;
  static const bool requireNumbers = true;
  static const bool requireSpecialChars = false;

  // Reminder Defaults
  static const List<int> remindBeforeOptions = [0, 5, 10, 15, 30, 60];
  static const int defaultRemindBeforeMinutes = 5;

  // Transaction Defaults
  static const String defaultCurrency = 'USD';
  static const String defaultLocale = 'en_US';

  // Pagination
  static const int itemsPerPage = 20;

  // Cache Duration
  static const Duration cacheExpiration = Duration(hours: 1);

  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm';

  // Notification Channels
  static const String reminderChannelId = 'reminder_notifications';
  static const String reminderChannelName = 'Reminders';
  static const String reminderChannelDescription = 'Notifications for your reminders and tasks';
}

