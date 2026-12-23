import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class TransactionHeader extends StatelessWidget {
  const TransactionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Transaksi',
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 22,
            color: Colors.neutralDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Lihat riwayat pemasukan dan pengeluaran.',
          style: AppTextStyle.regular.copyWith(
            fontSize: 13,
            color: Colors.neutral,
          ),
        ),
      ],
    );
  }
}
