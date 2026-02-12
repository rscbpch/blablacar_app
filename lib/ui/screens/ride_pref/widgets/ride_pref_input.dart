import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';

class RidePrefInput extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isPlaceholder;
  final VoidCallback onPressed;
  final VoidCallback? onRightIconPressed;

  const RidePrefInput({super.key, required this.icon, required this.label, this.isPlaceholder = false, required this.onPressed, this.onRightIconPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: BlaSpacings.m,
          vertical: BlaSpacings.s,
        ),
        child: Row(
          children: [
            Icon(icon, color: BlaColors.iconLight, size: 24),
            SizedBox(width: BlaSpacings.m),
            Expanded(
              child: Text(
                label,
                style: BlaTextStyles.body.copyWith(
                  color: isPlaceholder ? BlaColors.textLight : BlaColors.textNormal,
                ),
              ),
            ),
            if (onRightIconPressed != null)
              GestureDetector(
                onTap: onRightIconPressed,
                child: Icon(Icons.swap_vert, color: BlaColors.iconLight, size: 24),
              ),
          ],
        ),
      ),
    );
  }
}