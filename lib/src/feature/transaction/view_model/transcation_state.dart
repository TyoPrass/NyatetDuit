import 'package:equatable/equatable.dart';

class TranscationState extends Equatable {
  final String searchQuery;
  final String selectedMonth;
  final String activeFilter; // 'Semua', 'Pemasukan', 'Pengeluaran'

  const TranscationState({
    this.searchQuery = '',
    this.selectedMonth = 'Okt 2025',
    this.activeFilter = 'Semua',
  });

  TranscationState copyWith({
    String? searchQuery,
    String? selectedMonth,
    String? activeFilter,
  }) {
    return TranscationState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      activeFilter: activeFilter ?? this.activeFilter,
    );
  }

  @override
  List<Object?> get props => [searchQuery, selectedMonth, activeFilter];
}
