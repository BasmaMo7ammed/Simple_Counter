import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final bool isPrimary;

  const CounterButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isPrimary
          ? AppColors.coral
          : AppColors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 72,
          height: 72,
          child: Icon(
            icon,
            size: 30,
            color: isPrimary
                ? AppColors.white
                : AppColors.primary,
          ),
        ),
      ),
    );
  }
}
