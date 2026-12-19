import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class DashboardTransactionTile extends StatelessWidget {
  const DashboardTransactionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    this.isIncome = false,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String amount;
  final IconData icon;
  final bool isIncome;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = isIncome ? const Color(0xFF0369A1) : const Color(0xFFC62828);
    final softColor = isIncome
        ? const Color(0xFFDDF0FB)
        : const Color(0xFFFDEAEA);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE1ECF4)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: softColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.bold.copyWith(
                      fontSize: 14,
                      color: Colors.neutralDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyle.regular.copyWith(
                      fontSize: 12,
                      color: Colors.neutral,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: AppTextStyle.extraBold.copyWith(
                fontSize: 14,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
