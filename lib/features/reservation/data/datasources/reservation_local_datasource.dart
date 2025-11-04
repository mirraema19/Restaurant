import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/reservation/data/models/reservation_model.dart';

abstract class ReservationLocalDataSource {
  Future<List<ReservationModel>> getReservations();
  Future<void> cacheReservation(ReservationModel reservation);
}

class ReservationLocalDataSourceImpl implements ReservationLocalDataSource {
  final Box<ReservationModel> box;

  ReservationLocalDataSourceImpl({required this.box});

  @override
  Future<void> cacheReservation(ReservationModel reservation) async {
    // Usamos el folio como clave para asegurar que no se dupliquen
    await box.put(reservation.folio, reservation);
  }

  @override
  Future<List<ReservationModel>> getReservations() async {
    final reservations = box.values.toList();
    // Ordenar por fecha, de la más reciente a la más antigua
    reservations.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    return reservations;
  }
}