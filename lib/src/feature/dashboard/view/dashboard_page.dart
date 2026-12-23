import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../constant/color.dart';
import '../../balance/view/balance_page.dart';
import '../../balance/view_model/balance_view_model.dart';
import '../../profil/view/profil_page.dart' show ProfilePage;
import '../../profil/view_model/profile_view_model.dart';
import '../../transaction/view/transcation_page.dart';
import '../../transaction/view_model/transcation_view_model.dart';
import '../view_model/dashboard_state.dart';
import '../view_model/dashboard_view_model.dart';
import 'section/dashboard_balance_card.dart';
import 'section/dashboard_bottom_nav.dart';
import 'section/dashboard_header.dart';
import 'section/dashboard_income_expense_summary.dart';
import 'section/dashboard_info_banner.dart';
import 'section/dashboard_quick_actions.dart';
import 'section/dashboard_recent_transactions_section.dart';
import 'section/dashboard_wallet_summary_section.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<DashboardViewModel, DashboardState>(
      listenWhen: (prev, curr) =>
          prev.isLoggedOut != curr.isLoggedOut ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
        if (state.isLoggedOut) {
          context.go(AppRoutes.login);
        }
      },
      child: BlocBuilder<DashboardViewModel, DashboardState>(
        buildWhen: (prev, curr) => prev.currentIndex != curr.currentIndex,
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.neutralLight,
            bottomNavigationBar: DashboardBottomNav(
              currentIndex: state.currentIndex,
              onChanged: (index) =>
                  context.read<DashboardViewModel>().changeTab(index),
            ),
            body: IndexedStack(
              index: state.currentIndex,
              children: [
                const _DashboardHomeContent(),
                BlocProvider(
                  create: (_) => TranscationViewModel(),
                  child: const TranscationPage(),
                ),
                BlocProvider(
                  create: (_) => BalanceViewModel(),
                  child: const BalancePage(),
                ),
                BlocProvider(
                  create: (_) => ProfileViewModel(),
                  child: const ProfilePage(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DashboardHomeContent extends StatelessWidget {
  const _DashboardHomeContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<DashboardViewModel, DashboardState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                DashboardHeader(
                  username: state.username,
                  email: state.email,
                  photoUrl: state.photoUrl,
                ),
                const SizedBox(height: 16),
                const DashboardBalanceCard(),
                const SizedBox(height: 16),
                const DashboardIncomeExpenseSummary(),
                const SizedBox(height: 16),
                const DashboardQuickActions(),
                const SizedBox(height: 24),
                const DashboardWalletSummarySection(),
                const SizedBox(height: 24),
                const DashboardRecentTransactionsSection(),
                const SizedBox(height: 16),
                const DashboardInfoBanner(),
              ],
            ),
          );
        },
      ),
    );
  }
}
