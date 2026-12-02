import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/routes/app_router.dart';
import '../../../../app/routes/app_routes.dart';

class LoginViewModel extends Cubit<void> {
  LoginViewModel() : super(null);

  void registerPage() {
    AppRouter.router.go(AppRoutes.register);
  }
}
