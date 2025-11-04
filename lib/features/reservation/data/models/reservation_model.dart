import 'package:hive/hive.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';

part 'reservation_model.g.dart';

@HiveType(typeId: 2)
class ReservationModel extends Reservation {
  @HiveField(0)
  final String folio;
  
  @HiveField(1)
  final String userName;

  @HiveField(2)
  final DateTime dateTime;

  @HiveField(3)
  final int numberOfPeople;

  @HiveField(4)
  final String area;

  ReservationModel({
    required this.folio,
    required this.userName,
    required this.dateTime,
    required this.numberOfPeople,
    required this.area,
  }) : super(
          folio: folio,
          userName: userName,
          dateTime: dateTime,
          numberOfPeople: numberOfPeople,
          area: area,
        );
  
  factory ReservationModel.fromEntity(Reservation entity) {
    return ReservationModel(
      folio: entity.folio,
      userName: entity.userName,
      dateTime: entity.dateTime,
      numberOfPeople: entity.numberOfPeople,
      area: entity.area,
    );
  }
}