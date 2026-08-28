import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/secure_storage_service.dart';
import 'package:a_p_r_c/feature/account_security/data/cubit/account_security_state.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountSecurityCubit extends Cubit<AccountSecurityState> {
  AccountSecurityCubit() : super(AccountSecurityInitial());

  User? get currentUser => FirebaseAuthServices.currentFirebaseUser();

  String get email => currentUser?.email ?? "";
  bool isBiometricActive = false;

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(ChangePasswordLoading());

    try {
      await FirebaseAuthServices.reauthenticate(currentPassword);

      await currentUser!.updatePassword(newPassword);

      emit(ChangePasswordSuccess());
    } on FirebaseAuthException catch (e) {
      emit(ChangePasswordError(e.message ?? "Something went wrong"));
    } catch (_) {
      emit(ChangePasswordError("Something went wrong"));
    }
  }

  Future<void> deleteAccount({required String currentPassword}) async {
    emit(DeleteAccountLoading());

    try {
      await FirebaseAuthServices.reauthenticate(currentPassword);

      final uid = FirebaseAuthServices.currentUserId();

      if (uid == null) {
        emit(DeleteAccountError("User not found"));
        return;
      }

      await FirebaseAuthServices.deleteUser(uid);

      await currentUser!.delete();
      await FirebaseAuthServices.logout();

      emit(DeleteAccountSuccess());
    } on FirebaseAuthException catch (e) {
      emit(DeleteAccountError(e.message ?? "Something went wrong"));
    } catch (_) {
      emit(DeleteAccountError("Something went wrong"));
    }
  }

  Future<void> sendVerificationEmail() async {
    await FirebaseAuthServices.sendVerificationEmail();
  }

  Future<void> reloadUser() async {
    await currentUser?.reload();

    emit(EmailVerificationUpdated(isEmailVerified));
  }

  bool get isGoogleAccount {
    if (currentUser == null) return false;

    return currentUser!.providerData.any((e) => e.providerId == "google.com");
  }

  bool get isEmailAccount {
    if (currentUser == null) return false;

    return currentUser!.providerData.any((e) => e.providerId == "password");
  }

  bool get isEmailVerified {
    if (currentUser == null) return false;

    return currentUser!.emailVerified || isGoogleAccount;
  }

  Future<void> linkGoogleForVerification() async {
    emit(SendVerificationLoading());

    try {
      await FirebaseAuthServices.linkAccountWithGoogle();

      await reloadUser();

      emit(SendVerificationSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == "provider-already-linked") {
        await reloadUser();
        emit(SendVerificationSuccess());
      } else {
        emit(
          SendVerificationError(e.message ?? "Failed to link Google account"),
        );
      }
    } catch (e) {
      emit(SendVerificationError(e.toString()));
    }
  }
  Future<void> loadBiometricStatus() async {
    isBiometricActive = await FirebaseAuthServices.getBiometricEnabled();
    emit(BiometricStatusChanged(isBiometricActive));
  }

  Future<void> enableBiometric() async {
    isBiometricActive = true;
    emit(BiometricStatusChanged(true));

    await FirebaseAuthServices.setBiometricEnabled(true);
    await SecureStorageService.setBiometricEnabled(true);
  }

  Future<void> disableBiometric() async {
    isBiometricActive = false;
    emit(BiometricStatusChanged(false));

    await FirebaseAuthServices.setBiometricEnabled(false);
    await SecureStorageService.setBiometricEnabled(false);
  }

  Future<bool> isBiometricEnabled() async {
    return await FirebaseAuthServices.getBiometricEnabled();
  }

  // Future<void> enableBiometric() async {
  //   await FirebaseAuthServices.setBiometricEnabled(true);
  //
  //   emit(BiometricStatusChanged(true));
  // }
  //
  // Future<void> disableBiometric() async {
  //   await FirebaseAuthServices.setBiometricEnabled(false);
  //
  //   emit(BiometricStatusChanged(false));
  // }
}
