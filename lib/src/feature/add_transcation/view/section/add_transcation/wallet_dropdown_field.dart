import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../../constant/color.dart';
import '../../../../../constant/text_style.dart';

class WalletDropdownField extends StatelessWidget {
  const WalletDropdownField({
    super.key,
    required this.selectedWallet,
    required this.onChanged,
    this.wallets = const [
      'Rekening utama (BCA) — Rp12.500.000',
      'Dompet tunai — Rp850.000',
      'E-Wallet — Rp420.000',
    ],
  });

  final String selectedWallet;
  final List<String> wallets;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dompet',
          style: AppTextStyle.semiBold.copyWith(
            color: Colors.neutral,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.neutralLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0F2FE)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedWallet,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: Colors.neutral,
              ),
              style: AppTextStyle.medium.copyWith(
                color: Colors.neutralDark,
                fontSize: 14,
              ),
              items: wallets
                  .map(
                    (wallet) => DropdownMenuItem<String>(
                      value: wallet,
                      child: Text(wallet, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
