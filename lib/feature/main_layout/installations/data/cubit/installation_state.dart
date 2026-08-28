abstract class InstallationState {}

class InstallationInitial extends InstallationState {}

class InstallationLoading extends InstallationState {}

class InstallationSuccess extends InstallationState {}

class InstallationError extends InstallationState {
  final String message;
  InstallationError(this.message);
}