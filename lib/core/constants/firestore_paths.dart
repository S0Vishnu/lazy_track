/// Firestore collection and document paths
class FirestorePaths {
  // Users collection
  static String user(String userId) => 'users/$userId';

  // Reminders collection
  static String reminders(String userId) => 'users/$userId/reminders';
  static String reminder(String userId, String reminderId) =>
      'users/$userId/reminders/$reminderId';

  // Transactions collection
  static String transactions(String userId) => 'users/$userId/transactions';
  static String transaction(String userId, String transactionId) =>
      'users/$userId/transactions/$transactionId';

  // Categories collection
  static String categories(String userId) => 'users/$userId/categories';
  static String category(String userId, String categoryId) =>
      'users/$userId/categories/$categoryId';

  // User settings
  static String userSettings(String userId) => 'users/$userId/settings';
}

