import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../constant/icon.dart';
import 'add_transaction_state.dart';

class AddTransactionViewModel extends Cubit<AddTransactionState> {
  AddTransactionViewModel()
      : super(AddTransactionState(selectedDate: DateTime(2025, 10, 31)));

  void toggleType(bool isIncome) {
    if (state.isIncome == isIncome) return;
    emit(state.copyWith(isIncome: isIncome, clearError: true));
  }

  void selectQuickAmount(int amount) {
    emit(state.copyWith(selectedQuickAmount: amount, clearError: true));
  }

  void selectWallet(String wallet) {
    if (state.selectedWallet == wallet) return;
    emit(state.copyWith(selectedWallet: wallet, clearError: true));
  }

  void selectCategory(TransactionCategory category) {
    if (state.selectedCategory == category) return;
    emit(state.copyWith(selectedCategory: category, clearError: true));
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date, clearError: true));
  }

  void updateNote(String note) {
    emit(state.copyWith(note: note, clearError: true));
  }

  Future<void> saveTransaction() async {
    emit(state.copyWith(isLoading: true, clearError: true, isSaved: false));
    try {
      // Nanti hubungkan ke repository simpan transaksi
      emit(state.copyWith(isLoading: false, isSaved: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
