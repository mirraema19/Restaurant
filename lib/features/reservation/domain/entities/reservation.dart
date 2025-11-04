class Reservation {
  final String folio; // Identificador único
  final String userName;
  final DateTime dateTime;
  final int numberOfPeople;
  final String area; // 'Interior', 'Terraza', 'Bar'

  Reservation({
    required this.folio,
    required this.userName,
    required this.dateTime,
    required this.numberOfPeople,
    required this.area,
  });
}