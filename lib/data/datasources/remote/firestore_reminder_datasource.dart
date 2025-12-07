import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/exceptions.dart';
import '../../../domain/entities/reminder.dart';
import '../../models/reminder_model.dart';

/// Firestore datasource for reminders
class FirestoreReminderDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get all reminders for a user
  Future<List<Reminder>> getReminders(String userId) async {
    try {
      // Try with composite index first, fallback to single orderBy if index doesn't exist
      QuerySnapshot snapshot;
      try {
        snapshot = await _firestore
            .collection('users')
            .doc(userId)
            .collection('reminders')
            .orderBy('date')
            .orderBy('time')
            .get();
      } catch (e) {
        // If composite index doesn't exist, try with just date ordering
        if (e.toString().contains('index') || e.toString().contains('requires an index')) {
          snapshot = await _firestore
              .collection('users')
              .doc(userId)
              .collection('reminders')
              .orderBy('date')
              .get();
        } else {
          rethrow;
        }
      }

      final reminders = snapshot.docs
          .map((doc) => ReminderModel.fromFirestore(doc))
          .toList();
      
      // Sort by time if we couldn't use composite index
      reminders.sort((a, b) {
        final dateCompare = a.date.compareTo(b.date);
        if (dateCompare != 0) return dateCompare;
        return a.time.compareTo(b.time);
      });

      return reminders;
    } catch (e) {
      throw DataException('Failed to fetch reminders: ${e.toString()}');
    }
  }

  /// Get reminder by ID
  Future<Reminder> getReminderById(String userId, String reminderId) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('reminders')
          .doc(reminderId)
          .get();

      if (!doc.exists) {
        throw const NotFoundException('Reminder');
      }

      return ReminderModel.fromFirestore(doc);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw DataException('Failed to fetch reminder: ${e.toString()}');
    }
  }

  /// Create a new reminder
  Future<Reminder> createReminder(Reminder reminder) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      final docRef = _firestore
          .collection('users')
          .doc(reminder.userId)
          .collection('reminders')
          .doc(reminder.id);

      await docRef.set(reminderModel.toFirestore());
      return reminderModel;
    } catch (e) {
      throw DataException('Failed to create reminder: ${e.toString()}');
    }
  }

  /// Update an existing reminder
  Future<Reminder> updateReminder(Reminder reminder) async {
    try {
      final reminderModel = ReminderModel.fromEntity(reminder);
      final docRef = _firestore
          .collection('users')
          .doc(reminder.userId)
          .collection('reminders')
          .doc(reminder.id);

      await docRef.update(reminderModel.toFirestore());
      return reminderModel;
    } catch (e) {
      throw DataException('Failed to update reminder: ${e.toString()}');
    }
  }

  /// Delete a reminder
  Future<void> deleteReminder(String userId, String reminderId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('reminders')
          .doc(reminderId)
          .delete();
    } catch (e) {
      throw DataException('Failed to delete reminder: ${e.toString()}');
    }
  }

  /// Get upcoming reminders
  Future<List<Reminder>> getUpcomingReminders(String userId, {int limit = 10}) async {
    try {
      final now = DateTime.now();
      QuerySnapshot snapshot;
      
      try {
        // Try with composite index first
        snapshot = await _firestore
            .collection('users')
            .doc(userId)
            .collection('reminders')
            .where('isActive', isEqualTo: true)
            .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
            .orderBy('date')
            .orderBy('time')
            .limit(limit)
            .get();
      } catch (e) {
        // Fallback to single orderBy if composite index doesn't exist
        if (e.toString().contains('index') || e.toString().contains('requires an index')) {
          snapshot = await _firestore
              .collection('users')
              .doc(userId)
              .collection('reminders')
              .where('isActive', isEqualTo: true)
              .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
              .orderBy('date')
              .limit(limit * 2) // Get more to account for in-memory sorting
              .get();
        } else {
          rethrow;
        }
      }

      final reminders = snapshot.docs
          .map((doc) => ReminderModel.fromFirestore(doc))
          .toList();
      
      // Sort by date and time, then filter and limit
      reminders.sort((a, b) {
        final dateCompare = a.date.compareTo(b.date);
        if (dateCompare != 0) return dateCompare;
        return a.time.compareTo(b.time);
      });
      
      // Filter to only active and upcoming, then limit
      final nowDateTime = DateTime.now();
      final today = DateTime(nowDateTime.year, nowDateTime.month, nowDateTime.day);
      
      return reminders
          .where((r) {
            if (!r.isActive) return false;
            
            final reminderDate = DateTime(r.date.year, r.date.month, r.date.day);
            final reminderDateTime = DateTime(
              r.date.year,
              r.date.month,
              r.date.day,
              r.time.hour,
              r.time.minute,
            );
            
            // Include if reminder is in the future
            return reminderDateTime.isAfter(nowDateTime) || 
                   (reminderDate.isAfter(today));
          })
          .take(limit)
          .toList();
    } catch (e) {
      throw DataException('Failed to fetch upcoming reminders: ${e.toString()}');
    }
  }

  /// Stream of reminders for real-time updates
  Stream<List<Reminder>> remindersStream(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('reminders')
        .orderBy('date')
        .snapshots()
        .handleError((error) {
          // Log error for debugging
          print('Error in reminders stream: $error');
          throw DataException('Failed to load reminders: ${error.toString()}');
        })
        .map((snapshot) {
          try {
            final reminders = snapshot.docs
                .map((doc) => ReminderModel.fromFirestore(doc))
                .toList();
            
            // Sort by date and time
            reminders.sort((a, b) {
              final dateCompare = a.date.compareTo(b.date);
              if (dateCompare != 0) return dateCompare;
              return a.time.compareTo(b.time);
            });
            
            return reminders;
          } catch (e) {
            throw DataException('Failed to parse reminders: ${e.toString()}');
          }
        });
  }
}

