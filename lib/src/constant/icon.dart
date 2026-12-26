import 'package:material_ui/material_ui.dart';

class AppIcons {
  AppIcons._();

  static const String _basePath = 'assets/icon';

  static const String food = '$_basePath/food-icon.png';
  static const String transport = '$_basePath/gas-oil.png';
  static const String entertainment = '$_basePath/hiburan.png';
  static const String invoice = '$_basePath/invoice.png';
  static const String other = '$_basePath/lainnya.png';
  static const String health = '$_basePath/medic.png';
  static const String education = '$_basePath/pendidikan.png';
  static const String primary = '$_basePath/primary.png';
  static const String shopping = '$_basePath/shop.png';
  static const String social = '$_basePath/sosial.png';
}

enum TransactionCategory {
  food('Makanan', AppIcons.food, Icons.restaurant),
  transport(
    'Transportasi',
    AppIcons.transport,
    Icons.local_gas_station_outlined,
  ),
  shopping('Belanja', AppIcons.shopping, Icons.shopping_cart_outlined),
  entertainment('Hiburan', AppIcons.entertainment, Icons.movie_outlined),
  invoice('Tagihan', AppIcons.invoice, Icons.receipt_long_outlined),
  health('Kesehatan', AppIcons.health, Icons.medical_services_outlined),
  education('Pendidikan', AppIcons.education, Icons.school_outlined),
  social('Sosial', AppIcons.social, Icons.groups_outlined),
  primary('Kebutuhan', AppIcons.primary, Icons.home_outlined),
  other('Lainnya', AppIcons.other, Icons.more_horiz);

  const TransactionCategory(this.label, this.iconPath, this.fallbackIcon);

  final String label;
  final String iconPath;
  final IconData fallbackIcon;
}

class TransactionCategoryIcon extends StatelessWidget {
  const TransactionCategoryIcon({
    super.key,
    required this.category,
    this.size = 20,
    this.color,
  });

  final TransactionCategory category;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      category.iconPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      color: color,
      colorBlendMode: color != null ? BlendMode.srcIn : null,
      errorBuilder: (context, error, stackTrace) {
        return Icon(category.fallbackIcon, size: size, color: color);
      },
    );
  }
}
