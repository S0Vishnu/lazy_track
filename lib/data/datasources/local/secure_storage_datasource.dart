import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/error/exceptions.dart';

/// Secure storage datasource for sensitive data (biometric tokens, etc.)
class SecureStorageDatasource {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  /// Store auth token securely
  Future<void> storeAuthToken(String token) async {
    try {
      await _storage.write(key: 'auth_token', value: token);
    } catch (e) {
      throw CacheException('Failed to store auth token: ${e.toString()}');
    }
  }

  /// Get stored auth token
  Future<String?> getAuthToken() async {
    try {
      return await _storage.read(key: 'auth_token');
    } catch (e) {
      throw CacheException('Failed to read auth token: ${e.toString()}');
    }
  }

  /// Delete auth token
  Future<void> deleteAuthToken() async {
    try {
      await _storage.delete(key: 'auth_token');
    } catch (e) {
      throw CacheException('Failed to delete auth token: ${e.toString()}');
    }
  }

  /// Store biometric enabled flag
  Future<void> setBiometricEnabled(bool enabled) async {
    try {
      await _storage.write(key: 'biometric_enabled', value: enabled.toString());
    } catch (e) {
      throw CacheException('Failed to store biometric setting: ${e.toString()}');
    }
  }

  /// Get biometric enabled flag
  Future<bool> isBiometricEnabled() async {
    try {
      final value = await _storage.read(key: 'biometric_enabled');
      return value == 'true';
    } catch (e) {
      return false;
    }
  }

  /// Store user ID for biometric unlock
  Future<void> storeUserId(String userId) async {
    try {
      await _storage.write(key: 'user_id', value: userId);
    } catch (e) {
      throw CacheException('Failed to store user ID: ${e.toString()}');
    }
  }

  /// Get stored user ID
  Future<String?> getUserId() async {
    try {
      return await _storage.read(key: 'user_id');
    } catch (e) {
      throw CacheException('Failed to read user ID: ${e.toString()}');
    }
  }

  /// Clear all stored data
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      throw CacheException('Failed to clear secure storage: ${e.toString()}');
    }
  }
}

