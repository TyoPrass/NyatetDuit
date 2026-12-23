import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_state.dart';

class ProfileViewModel extends Cubit<ProfileState> {
  ProfileViewModel() : super(const ProfileState());
}
