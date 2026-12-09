import 'package:catat_duit/app/routes/app_router.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget configuring routing and app-wide settings.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Catat Duit',
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
    );
  }
}
