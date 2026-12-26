import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class AddWalletButton extends StatelessWidget {
  const AddWalletButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: onPressed ?? () {},
        style: FilledButton.styleFrom(
          backgroundColor: Colors.primary,
          foregroundColor: material.Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: const Icon(
          Icons.add_circle,
          size: 20,
          color: material.Colors.white,
        ),
        label: Text(
          'Tambah dompet',
          style: AppTextStyle.bold.copyWith(fontSize: 15),
        ),
      ),
    );
  }
}
