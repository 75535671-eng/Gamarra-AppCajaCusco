import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/movement_model.dart';
import '../../navigation/app_routes.dart';
import '../../ui/theme/app_colors.dart';
import '../../viewmodel/home_viewmodel.dart';
import '../widgets/cc_money_text.dart';
import '../widgets/cc_shadow_card.dart';

/// Panel principal post-login (datos mock en [HomeViewModel]).
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  static const _titles = ['Inicio', 'Cuentas', 'Créditos', 'Perfil'];

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_navIndex]),
        actions: [
          TextButton.icon(
            onPressed: () => AppNavigator.replaceWithLogin(context),
            icon: const Icon(Icons.logout_rounded, color: AppColors.darkRed),
            label: const Text(
              'Cerrar sesión',
              style: TextStyle(color: AppColors.darkRed, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxW = constraints.maxWidth >= 720 ? 640.0 : double.infinity;
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: _navIndex == 0
                ? _HomeTab(key: const ValueKey('home'), maxWidth: maxW, home: home)
                : _PlaceholderTab(key: ValueKey('tab_$_navIndex'), title: _titles[_navIndex]),
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (i) => setState(() => _navIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet_rounded),
            label: 'Cuentas',
          ),
          NavigationDestination(
            icon: Icon(Icons.credit_card_outlined),
            selectedIcon: Icon(Icons.credit_card_rounded),
            label: 'Créditos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({super.key, required this.maxWidth, required this.home});

  final double maxWidth;
  final HomeViewModel home;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Hola, ${home.user.nombre.split(' ').first}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              Text(
                'DNI ${home.user.dni}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.softBlack.withValues(alpha: 0.65),
                    ),
              ),
              const SizedBox(height: 24),
              CcShadowCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.accentYellow.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.savings_outlined, color: AppColors.darkRed),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ahorros soles',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppColors.softBlack.withValues(alpha: 0.65),
                                    ),
                              ),
                              const SizedBox(height: 4),
                              CcMoneyText(
                                home.savingsAccount.saldo,
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              CcShadowCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primaryRed.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.receipt_long_rounded, color: AppColors.darkRed),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Crédito activo — saldo pendiente',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppColors.softBlack.withValues(alpha: 0.65),
                                    ),
                              ),
                              const SizedBox(height: 4),
                              CcMoneyText(
                                home.activeCredit.montoPendiente,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 22),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Últimos movimientos',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ...home.movements.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _MovementTile(movement: m),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

class _MovementTile extends StatelessWidget {
  const _MovementTile({required this.movement});

  final MovementModel movement;

  String _formatDate(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd/$mm/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    return CcShadowCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          Icon(
            movement.monto >= 0 ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
            color: movement.monto >= 0 ? AppColors.darkRed : AppColors.softBlack.withValues(alpha: 0.55),
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movement.descripcion,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(movement.fecha),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.softBlack.withValues(alpha: 0.55),
                      ),
                ),
              ],
            ),
          ),
          CcMoneyText(movement.monto, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: CcShadowCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.construction_rounded, size: 48, color: AppColors.softBlack.withValues(alpha: 0.35)),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Sección disponible próximamente.\nS9: solo la pestaña Inicio está habilitada.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.softBlack.withValues(alpha: 0.65),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
