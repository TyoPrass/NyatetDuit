import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class DashboardSummaryCard extends StatelessWidget {
  const DashboardSummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.caption,
    required this.icon,
    required this.color,
    required this.backgroundColor,
    required this.iconBackgroundColor,
  });

  final String title;
  final String amount;
  final String caption;
  final IconData icon;
  final Color color;
  final Color backgroundColor;
  final Color iconBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0F2FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyle.bold.copyWith(fontSize: 14, color: color),
              ),
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: color),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              amount,
              style: AppTextStyle.extraBold.copyWith(
                fontSize: 20,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            caption,
            style: AppTextStyle.regular.copyWith(
              fontSize: 12,
              color: Colors.neutral,
            ),
          ),
        ],
      ),
    );
  }
}
