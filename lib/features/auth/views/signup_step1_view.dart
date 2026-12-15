import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_page_route.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/primary_button.dart';
import '../providers/signup_provider.dart';
import '../widgets/auth_card.dart';
import '../widgets/auth_headline.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/gender_toggle.dart';
import '../widgets/obscure_toggle.dart';
import 'signup_step2_view.dart';

/// Owns the [SignupProvider] shared by both sign-up steps.
class SignupStep1View extends StatelessWidget {
  const SignupStep1View({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => SignupProvider(),
    child: const _Step1Body(),
  );
}

class _Step1Body extends StatelessWidget {
  const _Step1Body();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SignupProvider>();
    final read = context.read<SignupProvider>();

    return AuthScaffold(
      children: [
        const SizedBox(height: 22),
        Text('Step 1 of 2', style: AppText.inter(12, color: AppColors.green)),
        const SizedBox(height: 8),
        const AuthHeadline(white: 'Create your', green: 'account.'),
        const SizedBox(height: 14),
        AuthCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextField(
                      label: 'First Name',
                      hint: 'First name',
                      errorText: p.firstNameError,
                      onChanged: read.setFirstName,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppTextField(
                      label: 'Last Name',
                      hint: 'Last name',
                      errorText: p.lastNameError,
                      onChanged: read.setLastName,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Email Address',
                hint: 'Enter your email address',
                prefixIcon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                errorText: p.emailError,
                onChanged: read.setEmail,
              ),
              const SizedBox(height: 12),
              Text('Gender', style: AppText.inter(13, weight: FontWeight.w500)),
              const SizedBox(height: 8),
              GenderToggle(value: p.gender, onChanged: read.setGender),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Password',
                hint: 'Create a strong password',
                prefixIcon: Icons.lock_outline_rounded,
                obscure: p.obscurePassword,
                errorText: p.passwordError,
                onChanged: read.setPassword,
                suffix: ObscureToggle(
                  obscure: p.obscurePassword,
                  onTap: read.toggleObscurePassword,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'At least 8 characters with letters, numbers and a special character',
                style: AppText.inter(10, color: AppColors.textMuted),
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Confirm Password',
                hint: 'Confirm your password',
                prefixIcon: Icons.lock_outline_rounded,
                obscure: p.obscureConfirm,
                errorText: p.confirmError,
                onChanged: read.setConfirm,
                suffix: ObscureToggle(
                  obscure: p.obscureConfirm,
                  onTap: read.toggleObscureConfirm,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Next',
          onTap: () {
            if (read.submitStep1()) {
              Navigator.of(context).push(
                AppPageRoute(
                  builder: (_) => ChangeNotifierProvider.value(
                    value: read,
                    child: const SignupStep2View(),
                  ),
                ),
              );
            }
          },
        ),
        const SizedBox(height: 14),
        Center(
          child: PressableScale(
            onTap: () => Navigator.of(context).maybePop(),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Already have an account? ',
                    style: AppText.inter(13, color: AppColors.textMuted),
                  ),
                  TextSpan(
                    text: 'Log in',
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
        ),
      ],
    );
  }
}
