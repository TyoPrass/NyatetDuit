import 'package:equatable/equatable.dart';

/// Base state for the splash screen flow.
sealed class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object?> get props => [];
}

/// Initial state before splash initialization starts.
final class SplashInitial extends SplashState {
  const SplashInitial();
}

/// State while splash initialization (e.g. session check) is running.
final class SplashLoading extends SplashState {
  const SplashLoading();
}

/// State when an active user session is found.
final class SplashAuthenticated extends SplashState {
  const SplashAuthenticated();
}

/// State when no active user session is found.
final class SplashUnauthenticated extends SplashState {
  const SplashUnauthenticated();
}
