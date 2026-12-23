import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class TransactionItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amountText;
  final IconData icon;
  final bool isIncome;
  final VoidCallback? onTap;

  const TransactionItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amountText,
    required this.icon,
    required this.isIncome,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconBgColor = isIncome
        ? const Color(0xFFDDF0FB)
        : const Color(0xFFFDEAEA);
    final accentColor = isIncome
        ? const Color(0xFF0369A1)
        : const Color(0xFFC62828);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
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
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accentColor, size: 20),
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
              const SizedBox(width: 8),
              Text(
                amountText,
                style: AppTextStyle.extraBold.copyWith(
                  fontSize: 14,
                  color: accentColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
