import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/text_style.dart';

class AmountInputCard extends StatelessWidget {
  const AmountInputCard({
    super.key,
    this.controller,
    required this.selectedQuickAmount,
    required this.onQuickAmountSelected,
  });

  final TextEditingController? controller;
  final int selectedQuickAmount;
  final ValueChanged<int> onQuickAmountSelected;

  static const List<MapEntry<int, String>> _quickAmounts = [
    MapEntry(50000, 'Rp50.000'),
    MapEntry(100000, 'Rp100.000'),
    MapEntry(250000, 'Rp250.000'),
    MapEntry(500000, 'Rp500.000'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: material.Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0F2FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nominal',
            style: AppTextStyle.semiBold.copyWith(
              color: Colors.neutral,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'Rp',
                style: AppTextStyle.bold.copyWith(
                  color: Colors.neutral,
                  fontSize: 22,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  initialValue: controller == null ? '250.000' : null,
                  keyboardType: TextInputType.number,
                  style: AppTextStyle.extraBold.copyWith(
                    color: Colors.neutralDark,
                    fontSize: 32,
                    letterSpacing: -0.5,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(color: Color(0xFFE0F2FE), height: 1),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _quickAmounts.map((entry) {
              final bool isSelected = entry.key == selectedQuickAmount;
              return _QuickAmountChip(
                label: entry.value,
                isSelected: isSelected,
                onTap: () => onQuickAmountSelected(entry.key),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? const Color(0xFFE0F2FE) : material.Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? Colors.primary
                  : const Color(0xFFE0F2FE),
            ),
          ),
          child: Text(
            label,
            style: (isSelected ? AppTextStyle.bold : AppTextStyle.semiBold)
                .copyWith(
                  color: isSelected ? Colors.tertiary : Colors.neutral,
                  fontSize: 13,
                ),
          ),
        ),
      ),
    );
  }
}
