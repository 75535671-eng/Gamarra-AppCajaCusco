/// Movimiento bancario ficticio (dato mock).
class MovementModel {
  const MovementModel({
    required this.descripcion,
    required this.monto,
    required this.fecha,
  });

  final String descripcion;
  final double monto;
  final DateTime fecha;
}
