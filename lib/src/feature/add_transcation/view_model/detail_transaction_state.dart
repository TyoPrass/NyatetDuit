import 'package:equatable/equatable.dart';

class DetailTransactionState extends Equatable {
  final String title;
  final String type;
  final String amount;
  final String dateTime;
  final String category;
  final String wallet;
  final String date;
  final String note;
  final String transactionId;
  final bool isLoading;
  final bool isDeleted;
  final String? errorMessage;

  const DetailTransactionState({
    this.title = 'Belanja supermarket',
    this.type = 'Pengeluaran',
    this.amount = '-Rp450.000',
    this.dateTime = '31 Oktober 2025 • 14:20 WIB',
    this.category = 'Kebutuhan Harian',
    this.wallet = 'Dompet tunai',
    this.date = '31 Oktober 2025',
    this.note = 'Belanja bahan makanan dan kebutuhan mingguan.',
    this.transactionId = 'TRX-20251031-02',
    this.isLoading = false,
    this.isDeleted = false,
    this.errorMessage,
  });

  DetailTransactionState copyWith({
    String? title,
    String? type,
    String? amount,
    String? dateTime,
    String? category,
    String? wallet,
    String? date,
    String? note,
    String? transactionId,
    bool? isLoading,
    bool? isDeleted,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DetailTransactionState(
      title: title ?? this.title,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      dateTime: dateTime ?? this.dateTime,
      category: category ?? this.category,
      wallet: wallet ?? this.wallet,
      date: date ?? this.date,
      note: note ?? this.note,
      transactionId: transactionId ?? this.transactionId,
      isLoading: isLoading ?? this.isLoading,
      isDeleted: isDeleted ?? this.isDeleted,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        title,
        type,
        amount,
        dateTime,
        category,
        wallet,
        date,
        note,
        transactionId,
        isLoading,
        isDeleted,
        errorMessage,
      ];
}
