import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../navigation/app_routes.dart';
import '../../ui/theme/app_colors.dart';
import '../../viewmodel/auth_viewmodel.dart';
import '../widgets/caja_cusco_logo.dart';

/// Pantalla de acceso — credenciales validadas en [AuthViewModel].
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel vm) async {
    FocusScope.of(context).unfocus();
    await vm.login(usuario: _userCtrl.text, password: _passCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();

    // Navegar al dashboard cuando el VM reporta éxito.
    if (auth.status == AuthStatus.success) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        auth.consumeSuccess();
        AppNavigator.replaceWithDashboard(context);
      });
    }

    final loading = auth.status == AuthStatus.loading;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxW = constraints.maxWidth >= 600 ? 420.0 : double.infinity;
          return Stack(
            children: [
              const _LoginHeaderBackground(),
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxW),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 4),
                          const CajaCuscoLogo(),
                          const SizedBox(height: 28),
                          Text(
                            'Banca móvil',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          const SizedBox(height: 28),
                          TextField(
                            controller: _userCtrl,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            enabled: !loading,
                            decoration: const InputDecoration(
                              labelText: 'Usuario / DNI',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _passCtrl,
                            obscureText: true,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) {
                              if (!loading) _submit(auth);
                            },
                            enabled: !loading,
                            decoration: const InputDecoration(
                              labelText: 'Contraseña',
                              prefixIcon: Icon(Icons.lock_outline_rounded),
                            ),
                          ),
                          if (auth.status == AuthStatus.error && auth.errorMessage != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              auth.errorMessage!,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.accentYellow,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                          const SizedBox(height: 28),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.darkRed,
                              foregroundColor: AppColors.white,
                              elevation: 3,
                              shadowColor: AppColors.softBlack.withValues(alpha: 0.35),
                            ),
                            onPressed: loading ? null : () => _submit(auth),
                            child: loading
                                ? const SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.white,
                                    ),
                                  )
                                : const Text('Ingresar'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LoginHeaderBackground extends StatelessWidget {
  const _LoginHeaderBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.darkRed, AppColors.primaryRed],
        ),
      ),
    );
  }
}
