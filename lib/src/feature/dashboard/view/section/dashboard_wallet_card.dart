import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class DashboardWalletCard extends StatelessWidget {
  const DashboardWalletCard({
    super.key,
    required this.name,
    required this.badge,
    required this.balance,
    required this.icon,
  });

  final String name;
  final String badge;
  final String balance;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0F2FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: Colors.tertiary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F9FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 10,
                    color: Colors.tertiary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            name,
            style: AppTextStyle.regular.copyWith(
              fontSize: 11,
              color: Colors.neutralDark,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              balance,
              style: AppTextStyle.extraBold.copyWith(
                fontSize: 14,
                color: Colors.neutralDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
