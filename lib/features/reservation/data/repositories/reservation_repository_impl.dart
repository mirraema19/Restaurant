import 'package:surimbo_restaurantes/features/reservation/data/datasources/reservation_local_datasource.dart';
import 'package:surimbo_restaurantes/features/reservation/data/models/reservation_model.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/repositories/reservation_repository.dart';

class ReservationRepositoryImpl implements ReservationRepository {
  final ReservationLocalDataSource localDataSource;

  // Lógica de negocio simple: Capacidad de mesas por área
  final Map<String, int> _capacityByArea = {
    'Interior': 20,
    'Terraza': 15,
    'Bar': 10,
  };

  ReservationRepositoryImpl({required this.localDataSource});

  @override
  Future<void> createReservation(Reservation reservation) async {
    final reservationModel = ReservationModel.fromEntity(reservation);
    await localDataSource.cacheReservation(reservationModel);
  }

  @override
  Future<List<Reservation>> getReservations() async {
    return await localDataSource.getReservations();
  }

  @override
  Future<bool> checkAvailability(DateTime dateTime, String area, int numberOfPeople) async {
    final allReservations = await localDataSource.getReservations();
    
    // Filtramos las reservaciones para la misma fecha, en la misma hora y misma área
    final reservationsInSameSlot = allReservations.where((res) {
      // Comparamos solo año, mes, día y hora.
      return res.area == area &&
             res.dateTime.year == dateTime.year &&
             res.dateTime.month == dateTime.month &&
             res.dateTime.day == dateTime.day &&
             res.dateTime.hour == dateTime.hour;
    }).toList();

    int peopleCountInSlot = 0;
    for (var res in reservationsInSameSlot) {
      peopleCountInSlot += res.numberOfPeople;
    }

    final areaCapacity = _capacityByArea[area] ?? 0;

    // Hay disponibilidad si las personas ya reservadas + las nuevas no superan la capacidad
    return (peopleCountInSlot + numberOfPeople) <= areaCapacity;
  }
}