import 'package:flutter/material.dart';

import '../../../core/widgets/glass_card.dart';

class AuthCard extends StatelessWidget {
  const AuthCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      GlassCard(padding: const EdgeInsets.all(16), radius: 24, child: child);
}
