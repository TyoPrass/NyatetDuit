import 'package:material_ui/material_ui.dart' hide Colors;

import 'dashboard_section_header.dart';
import 'dashboard_wallet_card.dart';

class DashboardWalletSummarySection extends StatelessWidget {
  const DashboardWalletSummarySection({super.key, this.onSeeAllTap});

  final VoidCallback? onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DashboardSectionHeader(
          title: 'Ringkasan dompet',
          count: 3,
          actionLabel: 'Lihat semua',
          onActionTap: onSeeAllTap,
        ),
        const SizedBox(height: 12),
        const IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: DashboardWalletCard(
                  name: 'Dompet tunai',
                  badge: 'Tunai',
                  balance: 'Rp850.000',
                  icon: Icons.payments_outlined,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: DashboardWalletCard(
                  name: 'Rekening utama',
                  badge: 'BCA',
                  balance: 'Rp12.500.000',
                  icon: Icons.credit_card,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: DashboardWalletCard(
                  name: 'GoPay',
                  badge: 'Digital',
                  balance: 'Rp1.500.000',
                  icon: Icons.account_balance_wallet_outlined,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
