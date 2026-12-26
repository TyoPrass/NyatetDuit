import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/text_style.dart';

class TransactionActionButtons extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TransactionActionButtons({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Colors.primary, Colors.tertiary],
              ),
            ),
            child: ElevatedButton.icon(
              onPressed: onEdit,
              icon: const Icon(
                Icons.edit,
                size: 17,
                color: material.Colors.white,
              ),
              label: Text(
                'Edit transaksi',
                style: AppTextStyle.semiBold.copyWith(
                  color: material.Colors.white,
                  fontSize: 14.5,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: material.Colors.transparent,
                shadowColor: material.Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: onDelete,
            icon: const Icon(
              Icons.delete_outline,
              size: 18,
              color: Color(0xFFC62828),
            ),
            label: Text(
              'Hapus transaksi',
              style: AppTextStyle.semiBold.copyWith(
                color: const Color(0xFFC62828),
                fontSize: 14.5,
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: const Color(0xFFFFF4F3),
              side: const BorderSide(color: Color(0xFFFDEAEA)),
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
