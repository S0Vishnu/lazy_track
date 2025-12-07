import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/entities/user.dart';
import '../data/models/user_model.dart';

/// Service to ensure user document exists in Firestore
class UserDocumentService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Ensure user document exists in Firestore
  /// Creates it if it doesn't exist, updates lastLoginAt if it does
  Future<void> ensureUserDocument(User user) async {
    try {
      final userDocRef = _firestore.collection('users').doc(user.id);
      final userDoc = await userDocRef.get();

      final userModel = UserModel.fromEntity(user);
      final now = DateTime.now();

      if (!userDoc.exists) {
        // Create new user document
        await userDocRef.set({
          ...userModel.toFirestore(),
          'lastLoginAt': Timestamp.fromDate(now),
        });
      } else {
        // Update last login time
        await userDocRef.update({
          'lastLoginAt': Timestamp.fromDate(now),
          if (user.displayName != null) 'displayName': user.displayName,
          if (user.photoUrl != null) 'photoUrl': user.photoUrl,
        });
      }
    } catch (e) {
      // Log error but don't throw - user document creation is not critical
      // The app can still work, but some features might be limited
      print('Warning: Failed to create/update user document: $e');
    }
  }

  /// Check if user document exists
  Future<bool> userDocumentExists(String userId) async {
    try {
      final userDoc = await _firestore.collection('users').doc(userId).get();
      return userDoc.exists;
    } catch (e) {
      print('Error checking user document: $e');
      return false;
    }
  }
}

