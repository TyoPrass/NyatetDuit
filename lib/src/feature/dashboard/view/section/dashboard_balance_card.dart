import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/text_style.dart';

class DashboardBalanceCard extends StatelessWidget {
  const DashboardBalanceCard({super.key, this.onPrivacyTap});

  final VoidCallback? onPrivacyTap;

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
          colors: [Color(0xFF0B5C8E), Color(0xFF004A7C)],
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
                style: AppTextStyle.medium.copyWith(
                  fontSize: 11,
                  letterSpacing: 1.2,
                  color: material.Colors.white.withValues(alpha: 0.75),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F3FC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '3 dompet aktif',
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 11,
                    color: const Color(0xFF0369A1),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Rp14.850.000',
            style: AppTextStyle.extraBold.copyWith(
              fontSize: 34,
              color: material.Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                size: 16,
                color: material.Colors.white.withValues(alpha: 0.75),
              ),
              const SizedBox(width: 6),
              Text(
                'Periode Oktober 2025',
                style: AppTextStyle.regular.copyWith(
                  fontSize: 13,
                  color: material.Colors.white.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(
              height: 1,
              color: material.Colors.white.withValues(alpha: 0.24),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Cash · BCA · GoPay',
                style: AppTextStyle.regular.copyWith(
                  fontSize: 12,
                  color: material.Colors.white.withValues(alpha: 0.75),
                ),
              ),
              InkWell(
                onTap: onPrivacyTap,
                child: Row(
                  children: [
                    const Icon(
                      Icons.visibility_outlined,
                      size: 18,
                      color: Color(0xFFFFFFFF),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Privasi',
                      style: AppTextStyle.semiBold.copyWith(
                        fontSize: 12,
                        color: material.Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
