import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/routes/app_router.dart';
import '../../../../app/routes/app_routes.dart';
import 'login_state_model.dart';

class LoginViewModel extends Cubit<LoginStateModel> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  LoginViewModel() : super(const LoginStateModel());

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordObscured: !state.isPasswordObscured));
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      emit(state.copyWith(errorMessage: 'Email dan kata sandi wajib diisi'));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      // TODO: Panggil LoginRepo di sini
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void registerPage() {
    AppRouter.router.go(AppRoutes.register);
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
