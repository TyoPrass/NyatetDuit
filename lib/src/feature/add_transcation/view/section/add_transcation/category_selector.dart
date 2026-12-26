import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/icon.dart';
import '../../../../../constant/text_style.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  final TransactionCategory selectedCategory;
  final ValueChanged<TransactionCategory> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Kategori',
          style: AppTextStyle.semiBold.copyWith(
            color: Colors.neutral,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: TransactionCategory.values.map((category) {
            final bool isSelected = category == selectedCategory;
            return _CategoryChip(
              category: category,
              isSelected: isSelected,
              onTap: () => onSelected(category),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final TransactionCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color textColor = isSelected ? Colors.tertiary : Colors.neutral;

    return Material(
      color: isSelected ? const Color(0xFFE0F2FE) : material.Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? Colors.primary : const Color(0xFFE0F2FE),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TransactionCategoryIcon(
                category: category,
                size: 16,
                color: textColor,
              ),
              const SizedBox(width: 6),
              Text(
                category.label,
                style: (isSelected ? AppTextStyle.bold : AppTextStyle.medium)
                    .copyWith(color: textColor, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
