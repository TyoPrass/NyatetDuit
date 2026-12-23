import 'package:equatable/equatable.dart';

class LoginStateModel extends Equatable {
  final bool isLoading;
  final bool isPasswordObscured;
  final bool isSuccess;
  final String? errorMessage;

  const LoginStateModel({
    this.isLoading = false,
    this.isPasswordObscured = true,
    this.isSuccess = false,
    this.errorMessage,
  });

  LoginStateModel copyWith({
    bool? isLoading,
    bool? isPasswordObscured,
    bool? isSuccess,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LoginStateModel(
      isLoading: isLoading ?? this.isLoading,
      isPasswordObscured: isPasswordObscured ?? this.isPasswordObscured,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        isPasswordObscured,
        isSuccess,
        errorMessage,
      ];
}
