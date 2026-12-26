import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/text_style.dart';

class NoteInputField extends StatelessWidget {
  const NoteInputField({super.key, this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Catatan (opsional)',
          style: AppTextStyle.semiBold.copyWith(
            color: Colors.neutral,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          style: AppTextStyle.regular.copyWith(
            color: Colors.neutralDark,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: 'Contoh: Bonus proyek bulan Oktober',
            hintStyle: AppTextStyle.regular.copyWith(
              color: Colors.neutral,
              fontSize: 14,
            ),
            filled: true,
            fillColor: Colors.neutralLight,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0F2FE)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
