import 'package:catat_duit/app/routes/app_routes.dart';
import 'package:catat_duit/src/feature/login/view/login_main_page.dart';
import 'package:catat_duit/src/feature/register/view/register_page.dart';
import 'package:catat_duit/src/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:catat_duit/src/feature/splash_screen/view/splash_screen_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../src/feature/login/view_model/login_view_model.dart';
import '../../src/feature/register/view_model/register_view_model.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: AppRoutes.splash,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => SplashCubit()..init(),
            child: const SplashScreenPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.login,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => LoginViewModel(),
            child: const LoginMainPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.register,
        name: AppRoutes.register,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => RegisterViewModel(),
            child: const RegisterPage(),
          );
        },
      ),
    ],
  );
}
