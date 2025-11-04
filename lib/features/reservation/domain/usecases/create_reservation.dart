import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/repositories/reservation_repository.dart';

class CreateReservation {
  final ReservationRepository repository;

  CreateReservation(this.repository);

  Future<void> call(Reservation reservation) async {
    return await repository.createReservation(reservation);
  }
}