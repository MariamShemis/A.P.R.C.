abstract class AccountSecurityState {}

class AccountSecurityInitial extends AccountSecurityState {}

class ChangePasswordLoading extends AccountSecurityState {}

class ChangePasswordSuccess extends AccountSecurityState {}

class ChangePasswordError extends AccountSecurityState {
  final String message;

  ChangePasswordError(this.message);
}

class DeleteAccountLoading extends AccountSecurityState {}

class DeleteAccountSuccess extends AccountSecurityState {}

class DeleteAccountError extends AccountSecurityState {
  final String message;

  DeleteAccountError(this.message);
}

class EmailVerificationUpdated extends AccountSecurityState {
  final bool verified;

  EmailVerificationUpdated(this.verified);
}

class SendVerificationLoading extends AccountSecurityState {}

class SendVerificationSuccess extends AccountSecurityState {}

class SendVerificationError extends AccountSecurityState {
  final String message;

  SendVerificationError(this.message);
}

class BiometricStatusChanged extends AccountSecurityState {
  final bool enabled;

  BiometricStatusChanged(this.enabled);
}
