import 'package:equatable/equatable.dart';

class DashboardState extends Equatable {
  final String username;
  final String email;
  final String? photoUrl;
  final int currentIndex;
  final bool isLoading;
  final bool isLoggedOut;
  final String? errorMessage;

  const DashboardState({
    this.username = '',
    this.email = '',
    this.photoUrl,
    this.currentIndex = 0,
    this.isLoading = false,
    this.isLoggedOut = false,
    this.errorMessage,
  });

  DashboardState copyWith({
    String? username,
    String? email,
    String? photoUrl,
    int? currentIndex,
    bool? isLoading,
    bool? isLoggedOut,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DashboardState(
      username: username ?? this.username,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      currentIndex: currentIndex ?? this.currentIndex,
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
        currentIndex,
        isLoading,
        isLoggedOut,
        errorMessage,
      ];
}
