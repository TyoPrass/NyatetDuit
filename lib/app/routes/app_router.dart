import 'package:catat_duit/app/routes/app_routes.dart';
import 'package:catat_duit/src/feature/add_transcation/view/add_transaction_page.dart';
import 'package:catat_duit/src/feature/add_transcation/view/detail_transaction_page.dart';
import 'package:catat_duit/src/feature/add_transcation/view_model/add_transaction_view_model.dart';
import 'package:catat_duit/src/feature/add_transcation/view_model/detail_transaction_view_mode.dart';
import 'package:catat_duit/src/feature/balance/view/balance_page.dart';
import 'package:catat_duit/src/feature/balance/view_model/balance_view_model.dart';
import 'package:catat_duit/src/feature/dashboard/view/dashboard_page.dart';
import 'package:catat_duit/src/feature/dashboard/view_model/dashboard_view_model.dart';
import 'package:catat_duit/src/feature/login/view/login_main_page.dart';
import 'package:catat_duit/src/feature/profil/view/profil_page.dart';
import 'package:catat_duit/src/feature/profil/view_model/profile_view_model.dart';
import 'package:catat_duit/src/feature/register/view/register_page.dart';
import 'package:catat_duit/src/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:catat_duit/src/feature/splash_screen/view/splash_screen_page.dart';
import 'package:catat_duit/src/feature/transaction/view/transcation_page.dart';
import 'package:catat_duit/src/feature/transaction/view_model/transcation_view_model.dart';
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
      GoRoute(
        path: AppRoutes.dashboard,
        name: AppRoutes.dashboard,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => DashboardViewModel()..loadUser(),
            child: const DashboardPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.transaction,
        name: AppRoutes.transaction,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => TranscationViewModel(),
            child: const TranscationPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.balance,
        name: AppRoutes.balance,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => BalanceViewModel(),
            child: const BalancePage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.profile,
        name: AppRoutes.profile,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => ProfileViewModel(),
            child: const ProfilePage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.addTransaction,
        name: AppRoutes.addTransaction,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => AddTransactionViewModel(),
            child: const AddTransactionPage(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.detailTransaction,
        name: AppRoutes.detailTransaction,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => DetailTransactionViewModel(),
            child: const DetailTransactionPage(),
          );
        },
      ),
    ],
  );
}
