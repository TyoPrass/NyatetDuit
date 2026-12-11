import 'package:catat_duit/src/feature/register/view_model/register_state.dart';
import 'package:material_ui/material_ui.dart' hide Colors;
import 'package:material_ui/material_ui.dart' as material show Colors;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../constant/color.dart';
import '../../../constant/text_style.dart';
import '../view_model/register_view_model.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<RegisterViewModel>();

    return BlocListener<RegisterViewModel, RegisterState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.isSuccess != current.isSuccess,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
        if (state.isSuccess) {
          context.go(AppRoutes.login);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.neutralLight,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),

                // Top Header
                _buildHeader(),

                const SizedBox(height: 36),

                // Hero Title & Subtitle
                Text(
                  'Mulai langkah\nbaikmu.',
                  style: AppTextStyle.bold.copyWith(
                    fontSize: 30,
                    height: 1.18,
                    letterSpacing: -0.6,
                    color: Colors.neutralDark,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Kelola keuangan lebih terarah, mulai hari ini.',
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 13.5,
                    color: Colors.neutral,
                  ),
                ),

                const SizedBox(height: 28),

                // Google Register Button
                _buildGoogleButton(context, viewModel),

                const SizedBox(height: 24),

                // Divider
                _buildDivider(),

                const SizedBox(height: 24),

                // Full Name Field
                Text(
                  'Nama lengkap',
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 13,
                    color: Colors.neutralDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: viewModel.nameController,
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 14,
                    color: Colors.neutralDark,
                  ),
                  decoration: _inputDecoration(
                    hintText: 'Masukkan nama lengkap',
                  ),
                ),

                const SizedBox(height: 16),

                // Email Field
                Text(
                  'Email',
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 13,
                    color: Colors.neutralDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: viewModel.emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 14,
                    color: Colors.neutralDark,
                  ),
                  decoration: _inputDecoration(hintText: 'nama@email.com'),
                ),

                const SizedBox(height: 16),

                // Password Field
                Text(
                  'Kata sandi',
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 13,
                    color: Colors.neutralDark,
                  ),
                ),
                const SizedBox(height: 8),
                BlocBuilder<RegisterViewModel, RegisterState>(
                  buildWhen: (previous, current) =>
                      previous.isPasswordObscured != current.isPasswordObscured,
                  builder: (context, state) {
                    return TextField(
                      controller: viewModel.passwordController,
                      obscureText: state.isPasswordObscured,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => viewModel.register(),
                      style: AppTextStyle.regular.copyWith(
                        fontSize: 14,
                        color: Colors.neutralDark,
                      ),
                      decoration: _inputDecoration(
                        hintText: 'Buat kata sandi',
                        suffixIcon: IconButton(
                          onPressed: viewModel.togglePasswordVisibility,
                          splashRadius: 20,
                          icon: Icon(
                            state.isPasswordObscured
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 20,
                            color: Colors.neutral,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  'Gunakan minimal 8 karakter.',
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 12,
                    color: Colors.neutral,
                  ),
                ),

                const SizedBox(height: 28),

                // Primary CTA Button ("Buat akun")
                BlocBuilder<RegisterViewModel, RegisterState>(
                  buildWhen: (previous, current) =>
                      previous.isLoading != current.isLoading,
                  builder: (context, state) {
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: state.isLoading ? null : viewModel.register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.primary,
                          foregroundColor: Colors.neutralDark,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: state.isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.neutralDark,
                                ),
                              )
                            : Text(
                                'Buat akun',
                                style: AppTextStyle.semiBold.copyWith(
                                  fontSize: 14.5,
                                  color: Colors.neutralDark,
                                ),
                              ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Login Prompt
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sudah punya akun? ',
                        style: AppTextStyle.regular.copyWith(
                          fontSize: 13,
                          color: Colors.neutral,
                        ),
                      ),
                      GestureDetector(
                        onTap: viewModel.loginPage,
                        child: Text(
                          'Masuk',
                          style: AppTextStyle.semiBold.copyWith(
                            fontSize: 13,
                            color: Colors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.tertiary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Center(
                child: Icon(
                  Icons.account_balance_wallet_outlined,
                  color: material.Colors.white,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'saku',
              style: AppTextStyle.extraBold.copyWith(
                fontSize: 24,
                letterSpacing: -0.5,
                color: Colors.neutralDark,
              ),
            ),
          ],
        ),
        Container(
          width: 20,
          height: 3,
          decoration: BoxDecoration(
            color: Colors.secondary,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ],
    );
  }

  Widget _buildGoogleButton(BuildContext context, RegisterViewModel viewModel) {
    return BlocBuilder<RegisterViewModel, RegisterState>(
      buildWhen: (previous, current) => previous.isLoading != current.isLoading,
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: state.isLoading ? null : viewModel.registerWithGoogle,
            style: OutlinedButton.styleFrom(
              backgroundColor: material.Colors.white,
              foregroundColor: Colors.neutralDark,
              side: const BorderSide(color: Color(0xFFDCE3EC), width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CustomPaint(
                  size: Size(18, 18),
                  painter: _GoogleLogoPainter(),
                ),
                const SizedBox(width: 10),
                Text(
                  'Lanjutkan dengan Google',
                  style: AppTextStyle.semiBold.copyWith(
                    fontSize: 14,
                    color: Colors.neutralDark,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFE2E8F0), thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'atau daftar dengan email',
            style: AppTextStyle.regular.copyWith(
              fontSize: 12,
              color: Colors.neutral,
            ),
          ),
        ),
        const Expanded(child: Divider(color: Color(0xFFE2E8F0), thickness: 1)),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    const borderColor = Color(0xFFDCE3EC);

    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyle.regular.copyWith(
        fontSize: 14,
        color: Colors.neutral.withValues(alpha: 0.75),
      ),
      filled: true,
      fillColor: material.Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderColor, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final center = Offset(w / 2, h / 2);
    final radius = w * 0.42;
    final strokeWidth = w * 0.18;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    final rect = Rect.fromCircle(center: center, radius: radius);

    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, -2.5, 1.9, false, paint);

    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, 2.5, 1.3, false, paint);

    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, 0.7, 1.8, false, paint);

    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, -0.1, 0.85, false, paint);

    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromLTWH(
        w * 0.5,
        h * 0.5 - (strokeWidth / 2),
        w * 0.48,
        strokeWidth,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
