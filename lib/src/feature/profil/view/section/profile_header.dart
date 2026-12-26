import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Profil',
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 30,
            color: Colors.neutralDark,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Kelola akun, keamanan, dan preferensimu.',
          style: AppTextStyle.regular.copyWith(
            fontSize: 14,
            color: Colors.neutral,
          ),
        ),
      ],
    );
  }
}
