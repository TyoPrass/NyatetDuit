import 'package:material_ui/material_ui.dart' hide Colors;

import 'dashboard_section_header.dart';
import 'dashboard_transaction_tile.dart';

class DashboardRecentTransactionsSection extends StatelessWidget {
  const DashboardRecentTransactionsSection({super.key, this.onSeeHistoryTap});

  final VoidCallback? onSeeHistoryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DashboardSectionHeader(
          title: 'Transaksi terakhir',
          actionLabel: 'Lihat riwayat',
          onActionTap: onSeeHistoryTap,
        ),
        const SizedBox(height: 12),
        const DashboardTransactionTile(
          title: 'Gaji bulanan',
          subtitle: 'Gaji • Rekening utama',
          amount: '+Rp8.500.000',
          icon: Icons.payments_outlined,
          isIncome: true,
        ),
        const SizedBox(height: 10),
        const DashboardTransactionTile(
          title: 'Belanja supermarket',
          subtitle: 'Kebutuhan • Dompet tunai',
          amount: '−Rp450.000',
          icon: Icons.shopping_cart_outlined,
        ),
        const SizedBox(height: 10),
        const DashboardTransactionTile(
          title: 'Makan siang tim',
          subtitle: 'Makanan • GoPay',
          amount: '−Rp75.000',
          icon: Icons.restaurant,
        ),
        const SizedBox(height: 10),
        const DashboardTransactionTile(
          title: 'Bensin motor',
          subtitle: 'Transportasi • Dompet tunai',
          amount: '−Rp35.000',
          icon: Icons.local_gas_station_outlined,
        ),
      ],
    );
  }
}
