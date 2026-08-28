import 'package:flutter/foundation.dart';
import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication auth = LocalAuthentication();

  Future<bool> authenticate() async {
    try {
      final supported = await auth.isDeviceSupported();
      final canCheck = await auth.canCheckBiometrics;

      debugPrint("supported $supported");
      debugPrint("canCheck $canCheck");

      if (!supported || !canCheck) {
        return false;
      }

      return await auth.authenticate(
        localizedReason: "Authenticate to login",
        biometricOnly: false,
        persistAcrossBackgrounding: true,
      );
    } catch (e) {
      debugPrint("Biometric error $e");
      return false;
    }
  }
}
