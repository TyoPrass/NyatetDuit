import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../login/repo/login_repo.dart';
import 'dashboard_state.dart';

class DashboardViewModel extends Cubit<DashboardState> {
  final _loginRepo = LoginRepo();

  DashboardViewModel() : super(const DashboardState());

  void loadUser() {
    final user = FirebaseAuth.instance.currentUser;
    final displayName = user?.displayName?.trim();
    final email = user?.email ?? '';
    final username = (displayName != null && displayName.isNotEmpty)
        ? displayName
        : (email.isNotEmpty ? email.split('@').first : 'Pengguna');

    emit(state.copyWith(
      username: username,
      email: email,
      photoUrl: user?.photoURL,
    ));
  }

  void changeTab(int index) {
    if (index == state.currentIndex) return;
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> logout() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      await _loginRepo.logout();
      emit(state.copyWith(isLoading: false, isLoggedOut: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
