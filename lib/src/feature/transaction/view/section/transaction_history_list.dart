
import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';
import 'transaction_item_card.dart';

class TransactionHistoryList extends StatelessWidget {
  const TransactionHistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Riwayat transaksi',
              style: AppTextStyle.extraBold.copyWith(
                fontSize: 16,
                color: Colors.neutralDark,
              ),
            ),
            Text(
              'Oktober 2025',
              style: AppTextStyle.regular.copyWith(
                fontSize: 13,
                color: Colors.neutral,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            '31 Oktober 2025',
            style: AppTextStyle.medium.copyWith(
              fontSize: 12,
              color: Colors.neutral,
            ),
          ),
        ),
        const TransactionItemCard(
          title: 'Gaji bulanan',
          subtitle: 'Gaji • Rekening utama',
          amountText: '+Rp8.500.000',
          icon: Icons.payments_outlined,
          isIncome: true,
        ),
        const TransactionItemCard(
          title: 'Belanja supermarket',
          subtitle: 'Kebutuhan • Dompet tunai',
          amountText: '−Rp450.000',
          icon: Icons.shopping_cart_outlined,
          isIncome: false,
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            '30 Oktober 2025',
            style: AppTextStyle.medium.copyWith(
              fontSize: 12,
              color: Colors.neutral,
            ),
          ),
        ),
        const TransactionItemCard(
          title: 'Makan siang tim',
          subtitle: 'Makanan • GoPay',
          amountText: '−Rp75.000',
          icon: Icons.restaurant_outlined,
          isIncome: false,
        ),
        const TransactionItemCard(
          title: 'Bensin motor',
          subtitle: 'Transportasi • Dompet tunai',
          amountText: '−Rp35.000',
          icon: Icons.local_gas_station_outlined,
          isIncome: false,
        ),
      ],
    );
  }
}
