import 'package:catat_duit/src/feature/transaction/view_model/transcation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TranscationViewModel extends Cubit<TranscationState> {
  TranscationViewModel() : super(TranscationState());
}