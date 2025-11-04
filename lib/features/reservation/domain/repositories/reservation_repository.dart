import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';

abstract class ReservationRepository {
  Future<List<Reservation>> getReservations();
  Future<void> createReservation(Reservation reservation);
  Future<bool> checkAvailability(DateTime dateTime, String area, int numberOfPeople);
}