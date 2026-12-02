import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/routes/app_router.dart';
import '../../../../app/routes/app_routes.dart';

class RegisterViewModel extends Cubit<void> {
    RegisterViewModel() : super(null);
    
    void loginPage() {
        AppRouter.router.go(AppRoutes.login);
    }
}
