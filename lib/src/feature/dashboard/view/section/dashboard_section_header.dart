import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class DashboardSectionHeader extends StatelessWidget {
  const DashboardSectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
    this.count,
    this.onActionTap,
  });

  final String title;
  final String actionLabel;
  final int? count;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 18,
            color: Colors.neutralDark,
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFDDF0FB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$count',
              style: AppTextStyle.bold.copyWith(
                fontSize: 12,
                color: const Color(0xFF0369A1),
              ),
            ),
          ),
        ],
        const Spacer(),
        GestureDetector(
          onTap: onActionTap,
          child: Text(
            actionLabel,
            style: AppTextStyle.bold.copyWith(
              fontSize: 13,
              color: const Color(0xFF0369A1),
            ),
          ),
        ),
      ],
    );
  }
}
