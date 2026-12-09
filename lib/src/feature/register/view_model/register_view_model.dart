import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/routes/app_router.dart';
import '../../../../app/routes/app_routes.dart';
import '../../login/repo/login_repo.dart';
import '../repo/register_repo.dart';
import 'register_state.dart';

class RegisterViewModel extends Cubit<RegisterState> {
  RegisterViewModel() : super(const RegisterState());

  final _registerRepo = RegisterRepo();
  final _loginRepo = LoginRepo();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordObscured: !state.isPasswordObscured));
  }

  Future<void> register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      emit(state.copyWith(errorMessage: 'Semua field wajib diisi'));
      return;
    }

    if (password.length < 8) {
      emit(state.copyWith(errorMessage: 'Kata sandi minimal 8 karakter'));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      await _registerRepo.registerWithEmail(
        name: name,
        email: email,
        password: password,
      );
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> registerWithGoogle() async {
    if (state.isLoading) return;

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      await _loginRepo.signInWithGoogle();
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void loginPage() {
    AppRouter.router.go(AppRoutes.login);
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
