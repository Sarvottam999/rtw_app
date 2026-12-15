import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Six single-digit boxes with auto-advance and backspace handling.
class OtpInput extends StatefulWidget {
  const OtpInput({super.key, required this.onChanged, this.length = 6});
  final ValueChanged<String> onChanged;
  final int length;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late final List<TextEditingController> _c = List.generate(
    widget.length,
    (_) => TextEditingController(),
  );
  late final List<FocusNode> _f = List.generate(
    widget.length,
    (_) => FocusNode(),
  );

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    for (final f in _f) {
      f.dispose();
    }
    super.dispose();
  }

  void _emit() => widget.onChanged(_c.map((e) => e.text).join());

  void _onChanged(int i, String v) {
    if (v.isNotEmpty && i < widget.length - 1) _f[i + 1].requestFocus();
    if (v.isEmpty && i > 0) _f[i - 1].requestFocus();
    _emit();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.length, (i) {
        return SizedBox(
          width: 44,
          height: 44,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFF353D39),
              border: Border.all(color: const Color(0x4D37C26E)),
            ),
            child: TextField(
              controller: _c[i],
              focusNode: _f[i],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              cursorColor: AppColors.green,
              style: AppText.inter(18, weight: FontWeight.w600),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(1),
              ],
              decoration: const InputDecoration(
                border: InputBorder.none,
                counterText: '',
              ),
              onChanged: (v) => _onChanged(i, v),
            ),
          ),
        );
      }),
    );
  }
}
