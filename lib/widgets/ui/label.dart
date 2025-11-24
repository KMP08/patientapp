import 'package:flutter/material.dart';
import '../../design/tokens.dart';

class UiLabel extends StatelessWidget {
  const UiLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.foreground,
      ),
    );
  }
}
