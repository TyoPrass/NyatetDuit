import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key, this.onEditProfile});

  final VoidCallback? onEditProfile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: material.Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE0F2FE)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFFE0F2FE),
                child: Icon(
                  Icons.person_rounded,
                  size: 32,
                  color: Colors.neutral,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mandiri',
                      style: AppTextStyle.extraBold.copyWith(
                        fontSize: 18,
                        color: Colors.neutralDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'mandiri@example.com',
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 13,
                        color: Colors.neutral,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Aktif',
                  style: AppTextStyle.bold.copyWith(
                    fontSize: 12,
                    color: Colors.tertiary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton.icon(
              onPressed: onEditProfile ?? () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.tertiary,
                side: const BorderSide(color: Color(0xFFBAE6FD)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.person_outline_rounded, size: 19),
              label: Text(
                'Edit profil',
                style: AppTextStyle.bold.copyWith(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}