import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';

class DashboardInfoBanner extends StatelessWidget {
  const DashboardInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F9FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFBAE6FD)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 20, color: Colors.tertiary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '4 catatan baru tercatat pekan ini. Arus kas tetap terjaga!',
              style: AppTextStyle.regular.copyWith(
                fontSize: 13,
                color: Colors.tertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
