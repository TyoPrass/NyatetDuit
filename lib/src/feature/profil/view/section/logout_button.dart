import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/text_style.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: onPressed ?? () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: material.Colors.white,
          foregroundColor: const Color(0xFFC62828),
          side: const BorderSide(color: Color(0xFFE0F2FE)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: const Icon(
          Icons.logout_rounded,
          size: 20,
          color: Color(0xFFC62828),
        ),
        label: Text(
          'Keluar dari akun',
          style: AppTextStyle.bold.copyWith(fontSize: 15),
        ),
      ),
    );
  }
}
