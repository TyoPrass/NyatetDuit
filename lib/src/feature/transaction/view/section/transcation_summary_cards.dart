import 'package:material_ui/material_ui.dart' hide Colors;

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
            labelColor: Color(0xFF0369A1),
            backgroundColor: Color(0xFFFFFFFF),
            borderColor: Color(0xFFE1ECF4),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            label: 'Pengeluaran',
            amountText: '−Rp3.650.000',
            labelColor: Color(0xFFC62828),
            backgroundColor: Color(0xFFFFF4F3),
            borderColor: Color(0xFFFDEAEA),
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
  final Color backgroundColor;
  final Color borderColor;

  const _SummaryCard({
    required this.label,
    required this.amountText,
    required this.labelColor,
    required this.backgroundColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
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
                color: Colors.neutralDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
