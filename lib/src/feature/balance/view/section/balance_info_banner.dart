import 'package:material_ui/material_ui.dart';

class BalanceInfoBanner extends StatelessWidget {
  const BalanceInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF7FC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFCAE6F6)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: Color(0xFF0284C7),
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Saldo mengikuti catatanmu',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF03699B),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Pemasukan dan pengeluaran yang dicatat akan memperbarui saldo dompet terkait.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF0E7490),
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
