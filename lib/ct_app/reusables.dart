import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class CTBackButton extends StatelessWidget {
  const CTBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadButton.outline(
      padding: EdgeInsets.zero,
      child: const Icon(LucideIcons.x),
      onPressed: () => context.pop(),
    );
  }
}
