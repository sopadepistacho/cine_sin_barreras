import '../models/seat.dart';

class SeatsRepository {
  List<Seat> generateSeats() {
    final seats = <Seat>[];
    // Fila 1: PMR al inicio
    for (int i = 1; i <= 8; i++) {
      seats.add(Seat(
        row: 1,
        number: i,
        type: i <= 2 ? SeatType.pmr : SeatType.estandar,
        status: i == 3 ? SeatStatus.ocupada : SeatStatus.libre,
      ));
    }
    // Filas 2-4
    for (int r = 2; r <= 4; r++) {
      for (int i = 1; i <= 8; i++) {
        seats.add(Seat(
          row: r,
          number: i,
          type: SeatType.estandar,
          status: (r + i) % 3 == 0 ? SeatStatus.ocupada : SeatStatus.libre,
        ));
      }
    }
    return seats;
  }
}