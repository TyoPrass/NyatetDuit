import 'package:catat_duit/src/feature/splash_screen/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages initialization and session checking on the splash screen.
class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashInitial());

  /// Runs initial app startup checks before navigating away from splash.
  Future<void> init() async {
    emit(const SplashLoading());
    await Future.delayed(const Duration(seconds: 2));

    // TODO: Check saved session/token to decide authenticated vs unauthenticated.
    emit(const SplashUnauthenticated());
  }
}
