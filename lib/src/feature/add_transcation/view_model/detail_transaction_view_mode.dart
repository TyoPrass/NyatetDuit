import 'package:flutter_bloc/flutter_bloc.dart';

import 'detail_transaction_state.dart';

class DetailTransactionViewModel extends Cubit<DetailTransactionState> {
  DetailTransactionViewModel() : super(const DetailTransactionState());

  void loadDetail({
    String? title,
    String? type,
    String? amount,
    String? dateTime,
    String? category,
    String? wallet,
    String? date,
    String? note,
    String? transactionId,
  }) {
    emit(state.copyWith(
      title: title,
      type: type,
      amount: amount,
      dateTime: dateTime,
      category: category,
      wallet: wallet,
      date: date,
      note: note,
      transactionId: transactionId,
      clearError: true,
    ));
  }

  Future<void> deleteTransaction() async {
    emit(state.copyWith(isLoading: true, clearError: true, isDeleted: false));
    try {
      // Nanti hubungkan ke repository hapus transaksi
      emit(state.copyWith(isLoading: false, isDeleted: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
