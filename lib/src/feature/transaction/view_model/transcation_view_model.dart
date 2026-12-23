import 'package:catat_duit/src/feature/transaction/view_model/transcation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TranscationViewModel extends Cubit<TranscationState> {
  TranscationViewModel() : super(TranscationState());
  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void selectMonth(String month) {
    emit(state.copyWith(selectedMonth: month));
  }

  void selectFilter(String filter) {
    emit(state.copyWith(activeFilter: filter));
  }
}
