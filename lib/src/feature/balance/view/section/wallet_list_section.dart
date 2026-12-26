import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class WalletListSection extends StatelessWidget {
  const WalletListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dompet saya',
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 18,
            color: Colors.neutralDark,
          ),
        ),
        const SizedBox(height: 14),
        _WalletCardItem(
          icon: Icons.payments_outlined,
          title: 'Dompet tunai',
          subtitle: 'Tunai',
          amount: 'Rp850.000',
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _WalletCardItem(
          icon: Icons.credit_card_outlined,
          title: 'Rekening utama',
          subtitle: 'Bank • BCA',
          amount: 'Rp12.500.000',
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _WalletCardItem(
          icon: Icons.account_balance_wallet_outlined,
          title: 'GoPay',
          subtitle: 'Dompet digital',
          amount: 'Rp1.500.000',
          onTap: () {},
        ),
      ],
    );
  }
}

class _WalletCardItem extends StatelessWidget {
  const _WalletCardItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: material.Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.tertiary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.bold.copyWith(
                        fontSize: 15,
                        color: Colors.neutralDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 13,
                        color: Colors.neutral,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                amount,
                style: AppTextStyle.extraBold.copyWith(
                  fontSize: 15,
                  color: Colors.neutralDark,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.neutral,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
