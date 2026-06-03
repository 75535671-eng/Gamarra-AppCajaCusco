import 'package:flutter/foundation.dart';

/// Estados del flujo de autenticación (S9 — sin backend).
enum AuthStatus { idle, loading, success, error }

/// ViewModel de login: credenciales y estados mock.
class AuthViewModel extends ChangeNotifier {
  static const String _validUser = '12345678';
  static const String _validPassword = 'admin123';

  AuthStatus _status = AuthStatus.idle;
  String? _errorMessage;

  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;

  /// Simula validación local; datos fijos para la demo S9.
  Future<void> login({required String usuario, required String password}) async {
    _errorMessage = null;
    _status = AuthStatus.loading;
    notifyListeners();

    // Pequeña pausa para mostrar el estado "loading" en UI.
    await Future<void>.delayed(const Duration(milliseconds: 450));

    final ok = usuario.trim() == _validUser && password == _validPassword;
    if (ok) {
      _status = AuthStatus.success;
    } else {
      _status = AuthStatus.error;
      _errorMessage = 'Usuario o contraseña incorrectos.';
    }
    notifyListeners();
  }

  /// Limpia estado tras navegar (evita re-disparos de navegación).
  void consumeSuccess() {
    if (_status == AuthStatus.success) {
      _status = AuthStatus.idle;
      notifyListeners();
    }
  }

  void clearError() {
    if (_status == AuthStatus.error) {
      _status = AuthStatus.idle;
      _errorMessage = null;
      notifyListeners();
    }
  }
}
