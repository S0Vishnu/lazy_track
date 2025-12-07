import 'package:local_auth/local_auth.dart';
import '../core/error/exceptions.dart';

/// Biometric authentication service
class BiometricService {
  static final BiometricService _instance = BiometricService._internal();
  factory BiometricService() => _instance;
  BiometricService._internal();

  final LocalAuthentication _localAuth = LocalAuthentication();

  /// Check if biometric authentication is available
  Future<bool> isAvailable() async {
    try {
      return await _localAuth.canCheckBiometrics ||
          await _localAuth.isDeviceSupported();
    } catch (e) {
      return false;
    }
  }

  /// Get available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      return [];
    }
  }

  /// Authenticate using biometrics
  Future<bool> authenticate({String? reason}) async {
    try {
      final isAvailable = await this.isAvailable();
      if (!isAvailable) {
        throw const PermissionException('Biometric authentication not available');
      }

      return await _localAuth.authenticate(
        localizedReason: reason ?? 'Please authenticate to continue',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } on Exception catch (e) {
      throw PermissionException('Biometric authentication failed: ${e.toString()}');
    }
  }

  /// Stop authentication (if in progress)
  Future<void> stopAuthentication() async {
    await _localAuth.stopAuthentication();
  }
}

