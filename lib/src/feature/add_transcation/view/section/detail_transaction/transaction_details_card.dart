import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/text_style.dart';

class TransactionDetailsCard extends StatelessWidget {
  final String type;
  final String category;
  final String wallet;
  final String date;
  final String note;
  final String transactionId;

  const TransactionDetailsCard({
    super.key,
    required this.type,
    required this.category,
    required this.wallet,
    required this.date,
    required this.note,
    required this.transactionId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: material.Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE0F2FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rincian pencatatan',
            style: AppTextStyle.bold.copyWith(
              color: Colors.neutralDark,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          _DetailRow(label: 'Jenis transaksi', value: type),
          const _SectionDivider(),
          _DetailRow(
            label: 'Kategori',
            valueWidget: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.shopping_cart_outlined,
                  size: 16,
                  color: Colors.tertiary,
                ),
                const SizedBox(width: 6),
                Text(
                  category,
                  style: AppTextStyle.semiBold.copyWith(
                    color: Colors.neutralDark,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const _SectionDivider(),
          _DetailRow(label: 'Dompet', value: wallet),
          const _SectionDivider(),
          _DetailRow(label: 'Tanggal', value: date),
          const _SectionDivider(),
          Text(
            'Catatan',
            style: AppTextStyle.regular.copyWith(
              color: Colors.neutral,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            note,
            style: AppTextStyle.regular.copyWith(
              color: Colors.neutralDark,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const _SectionDivider(),
          _DetailRow(
            label: 'ID transaksi',
            value: transactionId,
            valueColor: Colors.neutral,
            valueStyle: AppTextStyle.medium,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? valueWidget;
  final Color valueColor;
  final TextStyle valueStyle;

  const _DetailRow({
    required this.label,
    this.value,
    this.valueWidget,
    this.valueColor = Colors.neutralDark,
    this.valueStyle = AppTextStyle.semiBold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyle.regular.copyWith(
            color: Colors.neutral,
            fontSize: 14,
          ),
        ),
        valueWidget ??
            Text(
              value ?? '',
              style: valueStyle.copyWith(
                color: valueColor,
                fontSize: 14,
              ),
            ),
      ],
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Divider(height: 1, thickness: 1, color: Color(0xFFF0F9FF)),
    );
  }
}
