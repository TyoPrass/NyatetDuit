import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/text_style.dart';

class DashboardQuickActions extends StatelessWidget {
  const DashboardQuickActions({super.key, this.onIncomeTap, this.onExpenseTap});

  final VoidCallback? onIncomeTap;
  final VoidCallback? onExpenseTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: onIncomeTap,
            icon: const Icon(Icons.add_circle),
            label: Text(
              'Pemasukan',
              style: AppTextStyle.bold.copyWith(fontSize: 14),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0EA5E9),
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onExpenseTap,
            icon: const Icon(Icons.remove_circle_outline),
            label: Text(
              'Pengeluaran',
              style: AppTextStyle.bold.copyWith(fontSize: 14),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFC62828),
              backgroundColor: const Color(0xFFFFFFFF),
              side: const BorderSide(color: Color(0xFFE1ECF4)),
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
