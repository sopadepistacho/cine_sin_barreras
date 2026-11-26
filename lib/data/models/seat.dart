enum SeatType { estandar, pmr }
enum SeatStatus { libre, ocupada, seleccionada }

class Seat {
  final int row;
  final int number;
  final SeatType type;
  SeatStatus status;
  Seat({
    required this.row,
    required this.number,
    required this.type,
    this.status = SeatStatus.libre,
  });

  String get label {
    final tipo = type == SeatType.pmr ? 'accesible' : 'estándar';
    final estado = switch (status) {
      SeatStatus.libre => 'libre',
      SeatStatus.ocupada => 'ocupada',
      SeatStatus.seleccionada => 'seleccionada',
    };
    return 'Butaca fila $row, asiento $number, $tipo, $estado';
  }
}