import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class ProfileSettingsSection extends StatelessWidget {
  const ProfileSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pengaturan',
          style: AppTextStyle.extraBold.copyWith(
            fontSize: 18,
            color: Colors.neutralDark,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: material.Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE0F2FE)),
          ),
          child: Column(
            children: [
              _SettingsMenuItem(
                icon: Icons.lock_outline_rounded,
                title: 'Keamanan akun',
                subtitle: 'Kata sandi dan metode masuk',
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
                onTap: () {},
              ),
              const Divider(height: 1, thickness: 1, color: Color(0xFFF0F9FF)),
              _SettingsMenuItem(
                icon: Icons.notifications_none_rounded,
                title: 'Notifikasi',
                subtitle: 'Pengingat pencatatan dan ringkasan',
                onTap: () {},
              ),
              const Divider(height: 1, thickness: 1, color: Color(0xFFF0F9FF)),
              _SettingsMenuItem(
                icon: Icons.settings_outlined,
                title: 'Preferensi aplikasi',
                subtitle: 'Bahasa Indonesia • Rupiah (IDR)',
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(18),
                ),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsMenuItem extends StatelessWidget {
  const _SettingsMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.borderRadius,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2FE),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.tertiary, size: 21),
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
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.neutral,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
