import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';

class BlaSearchBar extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onBackPressed;
  final VoidCallback onClearPressed;

  const BlaSearchBar({super.key, required this.hint, required this.controller, required this.onChanged, required this.onBackPressed, required this.onClearPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: Icon(Icons.chevron_left, color: BlaColors.iconNormal),
          onPressed: onBackPressed,
        ),
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            autofocus: true,
            style: BlaTextStyles.body.copyWith(color: BlaColors.textNormal),
            cursorColor: BlaColors.primary,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: BlaTextStyles.body.copyWith(color: BlaColors.neutralLighter),
              border: InputBorder.none,
            ),
          ),
        ),
        IconButton(
          icon: Icon(Icons.close, color: BlaColors.iconNormal),
          onPressed: onClearPressed,
        ),
      ],
    );
  }
}
