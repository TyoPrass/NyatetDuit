import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class BalanceInfoBanner extends StatelessWidget {
  const BalanceInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F9FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBAE6FD)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: Colors.tertiary,
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Saldo mengikuti catatanmu',
                  style: AppTextStyle.bold.copyWith(
                    fontSize: 14,
                    color: Colors.tertiary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pemasukan dan pengeluaran yang dicatat akan memperbarui saldo dompet terkait.',
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 13,
                    color: Colors.tertiary,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
