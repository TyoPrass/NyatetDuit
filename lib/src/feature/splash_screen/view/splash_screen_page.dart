import 'package:catat_duit/app/routes/app_routes.dart';
import 'package:catat_duit/src/constant/color.dart' as app_colors;
import 'package:catat_duit/src/constant/images.dart';
import 'package:catat_duit/src/constant/text_style.dart';
import 'package:catat_duit/src/feature/splash_screen/cubit/splash_cubit.dart';
import 'package:catat_duit/src/feature/splash_screen/cubit/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SplashScreenPage extends StatelessWidget {
  const SplashScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is SplashAuthenticated) {
          // TODO: Uncomment when dashboard route is registered in AppRouter.
          // context.go(AppRoutes.dashboard);
        } else if (state is SplashUnauthenticated) {
          context.go(AppRoutes.login);
        }
      },
      child: Scaffold(
        backgroundColor: app_colors.Colors.neutralLight,
        body: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                const Spacer(),
                _buildLogoOrbit(),
                const SizedBox(height: 12),
                Text(
                  'saku',
                  style: AppTextStyle.extraBold.copyWith(
                    fontSize: 36,
                    color: app_colors.Colors.neutralDark,
                    letterSpacing: -0.5,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Catat hari ini. Tenang esok nanti.',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 14,
                    color: app_colors.Colors.neutral,
                  ),
                ),
                const SizedBox(height: 24),
                BlocBuilder<SplashCubit, SplashState>(
                  builder: (context, state) {
                    if (state is SplashLoading || state is SplashInitial) {
                      return Container(
                        width: 32,
                        height: 4,
                        decoration: BoxDecoration(
                          color: app_colors.Colors.secondary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }
                    return const SizedBox(height: 4);
                  },
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Column(
                    children: [
                      Text(
                        'KEUANGAN PERSONAL',
                        style: AppTextStyle.semiBold.copyWith(
                          fontSize: 11,
                          letterSpacing: 1.8,
                          color: app_colors.Colors.neutral.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Langkah kecil untuk masa depan lebih baik.',
                        textAlign: TextAlign.center,
                        style: AppTextStyle.regular.copyWith(
                          fontSize: 12,
                          color: app_colors.Colors.neutral.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoOrbit() {
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: app_colors.Colors.primary.withValues(alpha: 0.14),
                width: 1,
              ),
              gradient: RadialGradient(
                colors: [
                  app_colors.Colors.primary.withValues(alpha: 0.10),
                  app_colors.Colors.primary.withValues(alpha: 0.0),
                ],
                stops: const [0.3, 1.0],
              ),
            ),
          ),
          Positioned(
            right: 2,
            top: 56,
            child: _orbitDot(size: 6, color: app_colors.Colors.primary),
          ),
          Positioned(
            left: 9,
            top: 132,
            child: _orbitDot(size: 5, color: app_colors.Colors.secondary),
          ),
          Image.asset(Images.logo, width: 96, height: 96, fit: BoxFit.contain),
        ],
      ),
    );
  }

  Widget _orbitDot({required double size, required Color color}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
