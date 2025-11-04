import 'package:flutter/foundation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/usecases/check_availability.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/usecases/create_reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/usecases/get_reservations.dart';

enum ReservationStatus { initial, loading, success, error }

class ReservationProvider extends ChangeNotifier {
  final GetReservations getReservations;
  final CreateReservation createReservation;
  final CheckAvailability checkAvailability;

  ReservationProvider({
    required this.getReservations,
    required this.createReservation,
    required this.checkAvailability,
  });

  List<Reservation> _reservations = [];
  List<Reservation> get reservations => _reservations;

  ReservationStatus _status = ReservationStatus.initial;
  ReservationStatus get status => _status;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> loadReservations() async {
    _status = ReservationStatus.loading;
    notifyListeners();
    _reservations = await getReservations();
    _status = ReservationStatus.success;
    notifyListeners();
  }

  Future<bool> addNewReservation(Reservation reservation) async {
    _status = ReservationStatus.loading;
    notifyListeners();

    // 1. Verificar disponibilidad
    final isAvailable = await checkAvailability(
      dateTime: reservation.dateTime,
      area: reservation.area,
      numberOfPeople: reservation.numberOfPeople,
    );

    if (!isAvailable) {
      _status = ReservationStatus.error;
      _errorMessage = 'No hay disponibilidad para la fecha, hora y área seleccionada. Por favor, intente con otra opción.';
      notifyListeners();
      return false;
    }

    // 2. Si hay disponibilidad, crear la reservación
    try {
      await createReservation(reservation);
      await loadReservations(); // Recargar la lista
      _status = ReservationStatus.success;
      notifyListeners();
      return true;
    } catch (e) {
      _status = ReservationStatus.error;
      _errorMessage = 'Ocurrió un error al crear la reservación.';
      notifyListeners();
      return false;
    }
  }
}