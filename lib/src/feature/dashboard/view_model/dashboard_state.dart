import 'package:equatable/equatable.dart';

class DashboardState extends Equatable {
  final String username;
  final String email;
  final String? photoUrl;
  final bool isLoading;
  final bool isLoggedOut;
  final String? errorMessage;

  const DashboardState({
    this.username = '',
    this.email = '',
    this.photoUrl,
    this.isLoading = false,
    this.isLoggedOut = false,
    this.errorMessage,
  });

  DashboardState copyWith({
    String? username,
    String? email,
    String? photoUrl,
    bool? isLoading,
    bool? isLoggedOut,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DashboardState(
      username: username ?? this.username,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      isLoading: isLoading ?? this.isLoading,
      isLoggedOut: isLoggedOut ?? this.isLoggedOut,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        username,
        email,
        photoUrl,
        isLoading,
        isLoggedOut,
        errorMessage,
      ];
}
