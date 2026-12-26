import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../constant/color.dart';

import 'section/add_wallet_button.dart';
import 'section/balance_header.dart';
import 'section/balance_info_banner.dart';
import 'section/total_balance_card.dart';
import 'section/wallet_list_section.dart';

class BalancePage extends StatelessWidget {
  const BalancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.neutralLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              BalanceHeader(),
              SizedBox(height: 20),
              TotalBalanceCard(),
              SizedBox(height: 24),
              WalletListSection(),
              SizedBox(height: 20),
              AddWalletButton(),
              SizedBox(height: 16),
              BalanceInfoBanner(),
            ],
          ),
        ),
      ),
    );
  }
}
