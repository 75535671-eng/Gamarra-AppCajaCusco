import 'package:flutter/foundation.dart';

import '../model/account_model.dart';
import '../model/credit_model.dart';
import '../model/movement_model.dart';
import '../model/user_model.dart';

/// Datos del dashboard — todo hardcodeado para S9.
class HomeViewModel extends ChangeNotifier {
  HomeViewModel() {
    _user = const UserModel(nombre: 'María Elena Quispe', dni: '12345678');
    _savings = const AccountModel(saldo: 12480.55);
    _credit = const CreditModel(montoPendiente: 3200.00);
    _movements = [
      MovementModel(
        descripcion: 'Transferencia recibida',
        monto: 350.00,
        fecha: DateTime(2026, 5, 12),
      ),
      MovementModel(
        descripcion: 'Pago tarjeta Visa',
        monto: -120.50,
        fecha: DateTime(2026, 5, 10),
      ),
      MovementModel(
        descripcion: 'Depósito ventanilla',
        monto: 800.00,
        fecha: DateTime(2026, 5, 8),
      ),
      MovementModel(
        descripcion: 'Cargo servicios',
        monto: -45.90,
        fecha: DateTime(2026, 5, 5),
      ),
    ];
  }

  late final UserModel _user;
  late final AccountModel _savings;
  late final CreditModel _credit;
  late final List<MovementModel> _movements;

  UserModel get user => _user;
  AccountModel get savingsAccount => _savings;
  CreditModel get activeCredit => _credit;
  List<MovementModel> get movements => List.unmodifiable(_movements);
}
