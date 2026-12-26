import 'package:equatable/equatable.dart';

import '../../../constant/icon.dart';

class AddTransactionState extends Equatable {
  final bool isIncome;
  final int selectedQuickAmount;
  final String selectedWallet;
  final TransactionCategory selectedCategory;
  final DateTime selectedDate;
  final String note;
  final bool isLoading;
  final bool isSaved;
  final String? errorMessage;

  const AddTransactionState({
    this.isIncome = true,
    this.selectedQuickAmount = 250000,
    this.selectedWallet = 'Rekening utama (BCA) — Rp12.500.000',
    this.selectedCategory = TransactionCategory.food,
    required this.selectedDate,
    this.note = '',
    this.isLoading = false,
    this.isSaved = false,
    this.errorMessage,
  });

  AddTransactionState copyWith({
    bool? isIncome,
    int? selectedQuickAmount,
    String? selectedWallet,
    TransactionCategory? selectedCategory,
    DateTime? selectedDate,
    String? note,
    bool? isLoading,
    bool? isSaved,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AddTransactionState(
      isIncome: isIncome ?? this.isIncome,
      selectedQuickAmount: selectedQuickAmount ?? this.selectedQuickAmount,
      selectedWallet: selectedWallet ?? this.selectedWallet,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedDate: selectedDate ?? this.selectedDate,
      note: note ?? this.note,
      isLoading: isLoading ?? this.isLoading,
      isSaved: isSaved ?? this.isSaved,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        isIncome,
        selectedQuickAmount,
        selectedWallet,
        selectedCategory,
        selectedDate,
        note,
        isLoading,
        isSaved,
        errorMessage,
      ];
}
