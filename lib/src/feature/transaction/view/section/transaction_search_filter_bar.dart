import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';
import '../../view_model/transcation_state.dart';
import '../../view_model/transcation_view_model.dart';

class TransactionHeaderSearchFilterBar extends StatelessWidget {
  const TransactionHeaderSearchFilterBar({super.key});

  static const _months = ['Okt 2025', 'Nov 2025', 'Des 2025'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE0F2FE)),
            ),
            child: TextField(
              onChanged: context.read<TranscationViewModel>().updateSearchQuery,
              style: AppTextStyle.regular.copyWith(
                fontSize: 14,
                color: Colors.neutralDark,
              ),
              decoration: InputDecoration(
                hintText: 'Cari transaksi',
                hintStyle: AppTextStyle.regular.copyWith(
                  fontSize: 14,
                  color: Colors.neutral,
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Colors.neutral,
                  size: 20,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        BlocSelector<TranscationViewModel, TranscationState, String>(
          selector: (state) => state.selectedMonth,
          builder: (context, selectedMonth) {
            return Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE0F2FE)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedMonth,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: Colors.neutral,
                  ),
                  style: AppTextStyle.medium.copyWith(
                    fontSize: 13,
                    color: Colors.neutralDark,
                  ),
                  items: _months.map((month) {
                    return DropdownMenuItem<String>(
                      value: month,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_month_outlined,
                            size: 16,
                            color: Colors.tertiary,
                          ),
                          const SizedBox(width: 6),
                          Text(month),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      context.read<TranscationViewModel>().selectMonth(value);
                    }
                  },
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
