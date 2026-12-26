import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart' hide Colors;

import '../../../../../app/routes/app_routes.dart';

class DashboardBottomNav extends StatelessWidget {
  const DashboardBottomNav({super.key, this.currentIndex = 0, this.onChanged});

  final int currentIndex;
  final ValueChanged<int>? onChanged;

  void _handleDestinationSelected(BuildContext context, int index) {
    if (onChanged != null) {
      onChanged!(index);
      return;
    }
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        context.go(AppRoutes.dashboard);
      case 1:
        context.go(AppRoutes.transaction);
      case 2:
        context.go(AppRoutes.balance);
      case 3:
        context.go(AppRoutes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) =>
          _handleDestinationSelected(context, index),
      backgroundColor: const Color(0xFFFFFFFF),
      indicatorColor: const Color(0xFFE0F2FE),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Beranda',
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(Icons.receipt_long),
          label: 'Transaksi',
        ),
        NavigationDestination(
          icon: Icon(Icons.account_balance_wallet_outlined),
          selectedIcon: Icon(Icons.account_balance_wallet),
          label: 'Dompet',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }
}
