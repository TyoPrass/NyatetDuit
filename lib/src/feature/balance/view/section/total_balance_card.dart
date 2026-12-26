import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class TotalBalanceCard extends StatelessWidget {
  const TotalBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.primary, Colors.tertiary],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOTAL SALDO DOMPET',
                style: AppTextStyle.bold.copyWith(
                  fontSize: 12,
                  letterSpacing: 1.2,
                  color: material.Colors.white.withValues(alpha: 0.85),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: material.Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '3 dompet aktif',
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 11,
                    color: Colors.neutralDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Rp14.850.000',
            style: AppTextStyle.extraBold.copyWith(
              fontSize: 34,
              color: material.Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Tunai  •  BCA  •  GoPay',
            style: AppTextStyle.medium.copyWith(
              fontSize: 13,
              color: material.Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
