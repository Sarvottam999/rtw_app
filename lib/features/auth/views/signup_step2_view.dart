import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/primary_button.dart';
import '../providers/signup_provider.dart';
import '../widgets/auth_card.dart';
import '../widgets/auth_headline.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/otp_input.dart';

class SignupStep2View extends StatelessWidget {
  const SignupStep2View({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SignupProvider>();
    final read = context.read<SignupProvider>();

    return AuthScaffold(
      children: [
        const SizedBox(height: 22),
        Text('Step 2 of 2', style: AppText.inter(12, color: AppColors.green)),
        const SizedBox(height: 8),
        const AuthHeadline(white: 'Verify your', green: 'number.'),
        const SizedBox(height: 14),
        AuthCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select City',
                style: AppText.inter(13, weight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              _CityDropdown(
                value: p.city,
                error: p.cityError,
                onChanged: read.setCity,
              ),
              const SizedBox(height: 14),
              AppTextField(
                label: 'Phone Number',
                hint: 'Enter phone number',
                prefixIcon: Icons.phone_outlined,
                prefix: Text(
                  '+91',
                  style: AppText.inter(14, weight: FontWeight.w600),
                ),
                keyboardType: TextInputType.phone,
                maxLength: 10,
                errorText: p.phoneError,
                onChanged: read.setPhone,
                suffix: PressableScale(
                  onTap: read.requestOtp,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lime,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      p.otpRequested ? 'Resend' : 'Get OTP',
                      style: AppText.inter(
                        11,
                        weight: FontWeight.w600,
                        color: AppColors.onLime,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Verify OTP',
                style: AppText.inter(13, weight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              OtpInput(onChanged: read.setOtp),
              if (p.otpError != null) ...[
                const SizedBox(height: 4),
                Text(
                  p.otpError!,
                  style: AppText.inter(11, color: AppColors.red),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Sign Up',
          color: AppColors.limeBright,
          onTap: () {
            if (read.submitStep2()) {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil(AppRoutes.shell, (_) => false);
            }
          },
        ),
        const SizedBox(height: 16),
        Center(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'By creating an account, you agree to our\n',
                  style: AppText.inter(11, color: AppColors.textMuted),
                ),
                TextSpan(
                  text: 'Terms of Service',
                  style: AppText.inter(11, color: AppColors.green),
                ),
                TextSpan(
                  text: ' and ',
                  style: AppText.inter(11, color: AppColors.textMuted),
                ),
                TextSpan(
                  text: 'Privacy Policy.',
                  style: AppText.inter(11, color: AppColors.green),
                ),
              ],
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(height: 1.6),
          ),
        ),
      ],
    );
  }
}

class _CityDropdown extends StatelessWidget {
  const _CityDropdown({
    required this.value,
    required this.error,
    required this.onChanged,
  });
  final String? value;
  final String? error;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF34413B), Color(0xFF28322D)],
            ),
            border: Border.all(
              color: error != null ? AppColors.red : AppColors.fieldBorder,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF2D3532),
              borderRadius: BorderRadius.circular(16),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textMuted,
              ),
              hint: Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.green,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Choose your city',
                    style: AppText.inter(14, color: AppColors.textHint),
                  ),
                ],
              ),
              selectedItemBuilder: (_) => [
                for (final c in SignupProvider.cities)
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(c, style: AppText.inter(14)),
                    ],
                  ),
              ],
              items: [
                for (final c in SignupProvider.cities)
                  DropdownMenuItem(
                    value: c,
                    child: Text(c, style: AppText.inter(14)),
                  ),
              ],
              onChanged: onChanged,
            ),
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: 4),
          Text(error!, style: AppText.inter(11, color: AppColors.red)),
        ],
      ],
    );
  }
}
