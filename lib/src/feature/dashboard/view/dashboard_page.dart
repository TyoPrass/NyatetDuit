import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../constant/color.dart';
import '../../../constant/text_style.dart';
import '../view_model/dashboard_state.dart';
import '../view_model/dashboard_view_model.dart';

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
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }
        if (state.isLoggedOut) {
          context.go(AppRoutes.login);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.neutralLight,
        body: SafeArea(
          child: BlocBuilder<DashboardViewModel, DashboardState>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTopBar(context, state),
                    const SizedBox(height: 28),
                    _buildBalanceCard(),
                    const SizedBox(height: 28),
                    Text(
                      'Aktivitas Terbaru',
                      style: AppTextStyle.bold.copyWith(
                        fontSize: 16,
                        color: Colors.neutralDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildEmptyActivityCard(),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, DashboardState state) {
    final initial = state.username.isNotEmpty
        ? state.username[0].toUpperCase()
        : 'S';

    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.tertiary,
          backgroundImage:
              state.photoUrl != null ? NetworkImage(state.photoUrl!) : null,
          child: state.photoUrl == null
              ? Text(
                  initial,
                  style: AppTextStyle.bold.copyWith(
                    fontSize: 16,
                    color: material.Colors.white,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, ${state.username}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.bold.copyWith(
                  fontSize: 18,
                  color: Colors.neutralDark,
                ),
              ),
              if (state.email.isNotEmpty)
                Text(
                  state.email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 12.5,
                    color: Colors.neutral,
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          onPressed: state.isLoading
              ? null
              : () => context.read<DashboardViewModel>().logout(),
          tooltip: 'Keluar',
          icon: state.isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(
                  Icons.logout_rounded,
                  color: Colors.neutralDark,
                ),
        ),
      ],
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.tertiary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Saldo',
            style: AppTextStyle.medium.copyWith(
              fontSize: 13,
              color: material.Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Rp 0',
            style: AppTextStyle.extraBold.copyWith(
              fontSize: 28,
              color: material.Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  label: 'Pemasukan',
                  amount: 'Rp 0',
                  icon: Icons.arrow_downward_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryItem(
                  label: 'Pengeluaran',
                  amount: 'Rp 0',
                  icon: Icons.arrow_upward_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required String label,
    required String amount,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: material.Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: material.Colors.white),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 11.5,
                    color: material.Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  amount,
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 13.5,
                    color: material.Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyActivityCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: material.Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 36,
            color: Colors.neutral.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 10),
          Text(
            'Belum ada catatan transaksi',
            style: AppTextStyle.semiBold.copyWith(
              fontSize: 14,
              color: Colors.neutralDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Mulai catat pemasukan dan pengeluaranmu hari ini.',
            textAlign: TextAlign.center,
            style: AppTextStyle.regular.copyWith(
              fontSize: 12.5,
              color: Colors.neutral,
            ),
          ),
        ],
      ),
    );
  }
}
