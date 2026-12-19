import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.username,
    this.email,
    this.photoUrl,
    this.onNotificationTap,
  });

  final String username;
  final String? email;
  final String? photoUrl;
  final VoidCallback? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    final hasPhoto = photoUrl != null && photoUrl!.isNotEmpty;

    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFFE1ECF4),
          backgroundImage: hasPhoto ? NetworkImage(photoUrl!) : null,
          child: hasPhoto
              ? null
              : const Icon(Icons.person, color: Color(0xFF64748B)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, ${username.isNotEmpty ? username : 'Pengguna'}!',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.extraBold.copyWith(
                  fontSize: 22,
                  color: Colors.neutralDark,
                ),
              ),
              Text(
                (email != null && email!.isNotEmpty)
                    ? email!
                    : 'Mandiri • Akun aktif',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.regular.copyWith(
                  fontSize: 13,
                  color: Colors.neutral,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: onNotificationTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE1ECF4)),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: Color(0xFF0369A1),
            ),
          ),
        ),
      ],
    );
  }
}
