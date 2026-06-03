import 'package:flutter/material.dart';

import '../../ui/theme/app_colors.dart';

/// Texto de monto en soles con color según signo (sin paquetes extra).
class CcMoneyText extends StatelessWidget {
  const CcMoneyText(this.amount, {super.key, this.style});

  final double amount;
  final TextStyle? style;

  static String formatSoles(double value) {
    final sign = value.isNegative ? '-' : '';
    return 'S/ $sign${value.abs().toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final base = style ??
        Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.softBlack,
            );
    final color = amount < 0 ? AppColors.darkRed : AppColors.softBlack;
    return Text(formatSoles(amount), style: base?.copyWith(color: color));
  }
}
