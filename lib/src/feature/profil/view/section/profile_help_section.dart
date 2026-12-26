import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class ProfileHelpSection extends StatelessWidget {
  const ProfileHelpSection({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bantuan',
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 18,
            color: Colors.neutralDark,
          ),
        ),
        const SizedBox(height: 14),
        Material(
          color: material.Colors.white,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: onTap ?? () {},
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE0F2FE)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.help_outline_rounded,
                      color: Colors.tertiary,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pusat bantuan',
                          style: AppTextStyle.bold.copyWith(
                            fontSize: 15,
                            color: Colors.neutralDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Panduan menggunakan Saku',
                          style: AppTextStyle.regular.copyWith(
                            fontSize: 13,
                            color: Colors.neutral,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.neutral,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
