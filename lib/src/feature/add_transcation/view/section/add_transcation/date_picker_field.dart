import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/text_style.dart';

class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.dateText,
    required this.onTap,
  });

  final String dateText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tanggal',
          style: AppTextStyle.semiBold.copyWith(
            color: Colors.neutral,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.neutralLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0F2FE)),
            ),
            child: Text(
              dateText,
              style: AppTextStyle.medium.copyWith(
                color: Colors.neutralDark,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
