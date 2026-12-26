import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;

import '../../../../../constant/icon.dart';
import 'category_selector.dart';
import 'date_picker_field.dart';
import 'note_input_field.dart';
import 'wallet_dropdown_field.dart';

class TransactionDetailsCard extends StatelessWidget {
  const TransactionDetailsCard({
    super.key,
    required this.selectedWallet,
    required this.selectedCategory,
    required this.selectedDateText,
    required this.onWalletChanged,
    required this.onCategorySelected,
    required this.onDateTap,
    this.noteController,
  });

  final String selectedWallet;
  final TransactionCategory selectedCategory;
  final String selectedDateText;
  final ValueChanged<String?> onWalletChanged;
  final ValueChanged<TransactionCategory> onCategorySelected;
  final VoidCallback onDateTap;
  final TextEditingController? noteController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: material.Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0F2FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WalletDropdownField(
            selectedWallet: selectedWallet,
            onChanged: onWalletChanged,
          ),
          const SizedBox(height: 18),
          CategorySelector(
            selectedCategory: selectedCategory,
            onSelected: onCategorySelected,
          ),
          const SizedBox(height: 18),
          DatePickerField(dateText: selectedDateText, onTap: onDateTap),
          const SizedBox(height: 18),
          NoteInputField(controller: noteController),
        ],
      ),
    );
  }
}
