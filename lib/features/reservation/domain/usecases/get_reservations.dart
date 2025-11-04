import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/repositories/reservation_repository.dart';

class GetReservations {
  final ReservationRepository repository;

  GetReservations(this.repository);

  Future<List<Reservation>> call() async {
    return await repository.getReservations();
  }
}