import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/primary_button.dart';
import '../providers/login_provider.dart';
import '../widgets/auth_card.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/obscure_toggle.dart';
import '../widgets/social_button.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginProvider(),
      child: const _LoginBody(),
    );
  }
}

class _LoginBody extends StatelessWidget {
  const _LoginBody();

  void _soon(BuildContext c, String what) => ScaffoldMessenger.of(c)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$what coming soon')));

  @override
  Widget build(BuildContext context) {
    final p = context.watch<LoginProvider>();
    final read = context.read<LoginProvider>();

    return AuthScaffold(
      children: [
        const SizedBox(height: 26),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: 'Welcome\n'),
              TextSpan(
                text: 'back.',
                style: AppText.inter(
                  36,
                  weight: FontWeight.w700,
                  height: 1.1,
                  color: AppColors.green,
                ),
              ),
              const TextSpan(text: '👋'),
            ],
          ),
          style: AppText.inter(36, weight: FontWeight.w700, height: 1.1),
        ),
        const SizedBox(height: 14),
        Text(
          'Log in to continue your impact journey',
          style: AppText.inter(14, color: AppColors.textMuted),
        ),
        const SizedBox(height: 20),
        AuthCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                label: 'Email',
                hint: 'Enter your email address',
                prefixIcon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                errorText: p.emailError,
                onChanged: read.setEmail,
              ),
              const SizedBox(height: 14),
              AppTextField(
                label: 'Password',
                hint: 'Enter your password',
                prefixIcon: Icons.lock_outline_rounded,
                obscure: p.obscure,
                errorText: p.passwordError,
                onChanged: read.setPassword,
                suffix: ObscureToggle(
                  obscure: p.obscure,
                  onTap: read.toggleObscure,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: PressableScale(
                      onTap: read.toggleRemember,
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: p.remember
                                  ? AppColors.green
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: AppColors.green),
                            ),
                            child: p.remember
                                ? const Icon(
                                    Icons.check_rounded,
                                    size: 15,
                                    color: AppColors.authBg,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              'Remember me',
                              overflow: TextOverflow.ellipsis,
                              style: AppText.inter(12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  PressableScale(
                    onTap: () => _soon(context, 'Password reset'),
                    child: Text(
                      'Forgot password?',
                      style: AppText.inter(
                        12,
                        weight: FontWeight.w500,
                        color: AppColors.green,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Log In',
                onTap: () {
                  if (read.submit()) {
                    Navigator.of(context).pushReplacementNamed(AppRoutes.shell);
                  }
                },
              ),
              const SizedBox(height: 18),
              Center(
                child: Text(
                  'or continue with',
                  style: AppText.inter(11, color: AppColors.textMuted),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: SocialButton(
                      label: 'Google',
                      icon: Text(
                        'G',
                        style: AppText.inter(20, weight: FontWeight.w700),
                      ),
                      onTap: () => _soon(context, 'Google sign-in'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SocialButton(
                      label: 'Phone',
                      icon: const Icon(
                        Icons.smartphone_rounded,
                        size: 22,
                        color: Colors.white,
                      ),
                      onTap: () => _soon(context, 'Phone sign-in'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        Center(
          child: Column(
            children: [
              PressableScale(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.signupStep1),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'New here? ',
                        style: AppText.inter(13, color: AppColors.textMuted),
                      ),
                      TextSpan(
                        text: 'Create your account →',
                        style: AppText.inter(
                          13,
                          weight: FontWeight.w600,
                          color: AppColors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'PEOPLE · PLANET · PURPOSE · TOGETHER',
                style: AppText.inter(
                  8,
                  color: AppColors.textMuted,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
