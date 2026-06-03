import 'package:flutter/material.dart';

import '../../ui/theme/app_colors.dart';

/// Logo Caja Cusco: recuadro blanco a **todo el ancho**; se compacta **solo en vertical**.
class CajaCuscoLogo extends StatelessWidget {
  const CajaCuscoLogo({super.key, this.compact = false});

  final bool compact;

  static const String _assetPath = 'assets/images/logo_caja_cusco.png';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        // Solo tamaño del logo; recuadro (padding/ancho) sin cambios.
        final logoH = (w * (compact ? 0.34 : 0.42)).clamp(104.0, 152.0);

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 16 : 20,
            vertical: compact ? 8 : 10,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.softBlack.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: Image.asset(
              _assetPath,
              height: logoH,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => _LogoFallback(compact: compact, maxWidth: w),
            ),
          ),
        );
      },
    );
  }
}

/// Respaldo si falta el asset.
class _LogoFallback extends StatelessWidget {
  const _LogoFallback({required this.compact, required this.maxWidth});

  final bool compact;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Text(
        'Caja Cusco',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.softBlack,
              fontSize: ((maxWidth * 0.065).clamp(18.0, 24.0)),
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
