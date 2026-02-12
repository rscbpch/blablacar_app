import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';

enum ButtonType { primary, secondary }

class BlaButton extends StatelessWidget {
  final ButtonType type;
  final String title;
  final Icon? icon;
  final double borderRadius;
  final VoidCallback onPressed;

  const BlaButton({super.key, required this.type, required this.title, this.icon, required this.onPressed, this.borderRadius = 16});

  @override
  Widget build(BuildContext context) {
    final bool isPrimary = type == ButtonType.primary;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: isPrimary ? BlaColors.primary : BlaColors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          border: isPrimary ? null : Border.all(color: BlaColors.neutralLighter, width: 2)
        ),
        padding: const EdgeInsets.all(BlaSpacings.m),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon?.icon,
                color: isPrimary ? BlaColors.white : BlaColors.primary,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              title,
              style: BlaTextStyles.button.copyWith(
                color: isPrimary ? BlaColors.white : BlaColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
