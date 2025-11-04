import 'package:surimbo_restaurantes/features/reservation/domain/repositories/reservation_repository.dart';

class CheckAvailability {
  final ReservationRepository repository;

  CheckAvailability(this.repository);

  Future<bool> call({required DateTime dateTime, required String area, required int numberOfPeople}) async {
    return await repository.checkAvailability(dateTime, area, numberOfPeople);
  }
}