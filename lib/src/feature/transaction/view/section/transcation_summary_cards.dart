import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class TransactionSummaryCards extends StatelessWidget {
  const TransactionSummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: _SummaryCard(
            label: 'Pemasukan',
            amountText: '+Rp8.500.000',
            labelColor: material.Colors.white,
            amountColor: material.Colors.white,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.primary, Colors.tertiary],
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            label: 'Pengeluaran',
            amountText: '−Rp3.650.000',
            labelColor: Color(0xFFC62828),
            amountColor: Colors.neutralDark,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFF5F5), Color(0xFFFEE2E2)],
            ),
            borderColor: Color(0xFFFECACA),
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String amountText;
  final Color labelColor;
  final Color amountColor;
  final Gradient gradient;
  final Color? borderColor;

  const _SummaryCard({
    required this.label,
    required this.amountText,
    required this.labelColor,
    required this.amountColor,
    required this.gradient,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(18),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyle.semiBold.copyWith(
              fontSize: 13,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amountText,
              style: AppTextStyle.extraBold.copyWith(
                fontSize: 18,
                color: amountColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
