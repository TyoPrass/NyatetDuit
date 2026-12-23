
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../constant/color.dart';
import '../../../../constant/text_style.dart';
import '../../view_model/transcation_state.dart';
import '../../view_model/transcation_view_model.dart';

class BalanceFilterTabs extends StatelessWidget {
  const BalanceFilterTabs({super.key});

  static const _tabs = ['Semua', 'Pemasukan', 'Pengeluaran'];

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TranscationViewModel, TranscationState, String>(
      selector: (state) => state.activeFilter,
      builder: (context, activeFilter) {
        return Row(
          children: _tabs.map((label) {
            final isLast = label == _tabs.last;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: isLast ? 0 : 8),
                child: _FilterChipButton(
                  label: label,
                  isActive: activeFilter == label,
                  onTap: () =>
                      context.read<TranscationViewModel>().selectFilter(label),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterChipButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFDDF0FB) : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? Colors.secondary : const Color(0xFFE1ECF4),
          ),
        ),
        child: Text(
          label,
          style: (isActive ? AppTextStyle.bold : AppTextStyle.medium).copyWith(
            fontSize: 13,
            color: isActive ? const Color(0xFF0369A1) : Colors.neutral,
          ),
        ),
      ),
    );
  }
}
