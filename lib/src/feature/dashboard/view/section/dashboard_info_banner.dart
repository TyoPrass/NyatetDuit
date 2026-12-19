import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/text_style.dart';

class DashboardInfoBanner extends StatelessWidget {
  const DashboardInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE6F3FC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE1ECF4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 20, color: Color(0xFF0369A1)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '4 catatan baru tercatat pekan ini. Arus kas tetap terjaga!',
              style: AppTextStyle.regular.copyWith(
                fontSize: 13,
                color: const Color(0xFF0369A1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
