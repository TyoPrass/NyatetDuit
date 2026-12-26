import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../constant/color.dart';
import '../../../constant/text_style.dart';
import 'section/detail_transaction/transaction_action_buttons.dart';
import 'section/detail_transaction/transaction_details_card.dart';
import 'section/detail_transaction/transaction_summary_card.dart';

class DetailTransactionPage extends StatelessWidget {
  const DetailTransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.neutralLight,
      appBar: AppBar(
        backgroundColor: material.Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leadingWidth: 68,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: Container(
            decoration: BoxDecoration(
              color: material.Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0F2FE)),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.neutralDark,
                size: 20,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        title: Text(
          'Detail transaksi',
          style: AppTextStyle.bold.copyWith(
            color: Colors.neutralDark,
            fontSize: 18,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            child: Container(
              width: 40,
              decoration: BoxDecoration(
                color: material.Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE0F2FE)),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.edit,
                  color: Colors.tertiary,
                  size: 18,
                ),
                onPressed: () {
                  // Aksi edit transaksi
                },
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              const TransactionSummaryCard(
                title: 'Belanja supermarket',
                type: 'Pengeluaran',
                amount: '-Rp450.000',
                dateTime: '31 Oktober 2025 • 14:20 WIB',
              ),
              const SizedBox(height: 18),
              const TransactionDetailsCard(
                type: 'Pengeluaran',
                category: 'Kebutuhan Harian',
                wallet: 'Dompet tunai',
                date: '31 Oktober 2025',
                note: 'Belanja bahan makanan dan kebutuhan mingguan.',
                transactionId: 'TRX-20251031-02',
              ),
              const SizedBox(height: 20),
              TransactionActionButtons(
                onEdit: () {
                  // Aksi edit transaksi
                },
                onDelete: () {
                  // Aksi hapus transaksi
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
