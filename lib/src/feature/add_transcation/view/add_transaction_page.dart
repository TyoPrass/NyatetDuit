import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../app/routes/app_routes.dart';
import '../../../constant/color.dart';
import '../../../constant/icon.dart';
import '../../../constant/text_style.dart';
import 'section/add_transcation/amount_input_card.dart';
import 'section/add_transcation/save_transaction_button.dart';
import 'section/add_transcation/transaction_details_card.dart';
import 'section/add_transcation/transaction_type_toggle.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  static const Color _borderColor = Color(0xFFE0F2FE);

  final TextEditingController _amountController = TextEditingController(
    text: '250.000',
  );
  final TextEditingController _noteController = TextEditingController();

  bool _isIncome = true;
  int _selectedQuickAmount = 250000;
  String _selectedWallet = 'Rekening utama (BCA) — Rp12.500.000';
  TransactionCategory _selectedCategory = TransactionCategory.food;
  DateTime _selectedDate = DateTime(2025, 10, 31);

  String _formatAmount(int amount) {
    final String raw = amount.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      final int positionFromEnd = raw.length - i;
      buffer.write(raw[i]);
      if (positionFromEnd > 1 && positionFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }

  String _formatDate(DateTime date) {
    const List<String> months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.neutralLight,
      appBar: AppBar(
        backgroundColor: Colors.neutralLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              decoration: BoxDecoration(
                color: material.Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _borderColor),
              ),
              child: const Icon(
                Icons.arrow_back,
                color: Colors.neutralDark,
                size: 20,
              ),
            ),
          ),
        ),
        title: Text(
          'Catat transaksi',
          style: AppTextStyle.bold.copyWith(
            color: Colors.neutralDark,
            fontSize: 18,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TransactionTypeToggle(
                isIncome: _isIncome,
                onChanged: (bool value) {
                  setState(() {
                    _isIncome = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              AmountInputCard(
                controller: _amountController,
                selectedQuickAmount: _selectedQuickAmount,
                onQuickAmountSelected: (int amount) {
                  setState(() {
                    _selectedQuickAmount = amount;
                    _amountController.text = _formatAmount(amount);
                  });
                },
              ),
              const SizedBox(height: 16),
              TransactionDetailsCard(
                selectedWallet: _selectedWallet,
                selectedCategory: _selectedCategory,
                selectedDateText: _formatDate(_selectedDate),
                noteController: _noteController,
                onWalletChanged: (String? wallet) {
                  if (wallet != null) {
                    setState(() {
                      _selectedWallet = wallet;
                    });
                  }
                },
                onCategorySelected: (TransactionCategory category) {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
                onDateTap: _pickDate,
              ),
              const SizedBox(height: 20),
              SaveTransactionButton(
                onPressed: () => context.push(AppRoutes.detailTransaction),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
