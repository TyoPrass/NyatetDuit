import 'package:material_ui/material_ui.dart' hide Colors;

import 'dashboard_summary_card.dart';

class DashboardIncomeExpenseSummary extends StatelessWidget {
  const DashboardIncomeExpenseSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: DashboardSummaryCard(
            title: 'Pemasukan',
            amount: '+Rp8.500.000',
            caption: 'Bulan ini',
            icon: Icons.arrow_downward,
            color: Color(0xFF0369A1),
            backgroundColor: Color(0xFFFFFFFF),
            iconBackgroundColor: Color(0xFFDDF0FB),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: DashboardSummaryCard(
            title: 'Pengeluaran',
            amount: '−Rp3.650.000',
            caption: 'Bulan ini',
            icon: Icons.arrow_upward,
            color: Color(0xFFC62828),
            backgroundColor: Color(0xFFFFF4F3),
            iconBackgroundColor: Color(0xFFFDEAEA),
          ),
        ),
      ],
    );
  }
}