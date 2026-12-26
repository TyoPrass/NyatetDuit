import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class BalanceHeader extends StatelessWidget {
  const BalanceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dompet',
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 30,
            color: Colors.neutralDark,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Pantau saldo tiap dompet di satu tempat.',
          style: AppTextStyle.regular.copyWith(
            fontSize: 14,
            color: Colors.neutral,
          ),
        ),
      ],
    );
  }
}
