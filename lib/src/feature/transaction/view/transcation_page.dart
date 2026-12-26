import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../app/routes/app_routes.dart';
import '../../../constant/color.dart';
import 'section/transaction_filter_tabs.dart';
import 'section/transaction_history_list.dart';
import 'section/transaction_search_filter_bar.dart';
import 'section/transcation_header.dart';
import 'section/transcation_summary_cards.dart';

class TranscationPage extends StatelessWidget {
  const TranscationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.neutralLight,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.addTransaction),
        backgroundColor: Colors.primary,
        foregroundColor: material.Colors.white,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 28),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 88),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              TransactionHeader(),
              SizedBox(height: 16),
              TransactionHeaderSearchFilterBar(),
              SizedBox(height: 16),
              TransactionSummaryCards(),
              SizedBox(height: 20),
              BalanceFilterTabs(),
              SizedBox(height: 20),
              TransactionHistoryList(),
            ],
          ),
        ),
      ),
    );
  }
}
