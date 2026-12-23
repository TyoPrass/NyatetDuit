import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../constant/color.dart';
import 'section/add_transaction_button.dart';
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TransactionHeader(),
              const SizedBox(height: 16),
              const TransactionHeaderSearchFilterBar(),
              const SizedBox(height: 16),
              const TransactionSummaryCards(),
              const SizedBox(height: 16),
              AddTransactionButton(onPressed: () {}),
              const SizedBox(height: 20),
              const BalanceFilterTabs(),
              const SizedBox(height: 20),
              const TransactionHistoryList(),
            ],
          ),
        ),
      ),
    );
  }
}
