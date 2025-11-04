import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/providers/reservation_provider.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/widgets/reservation_card.dart';

class MyReservationsPage extends StatelessWidget {
  const MyReservationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReservationProvider>();
    final reservations = provider.reservations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Reservaciones'),
      ),
      body: Builder(
        builder: (context) {
          if (provider.status == ReservationStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (reservations.isEmpty) {
            return const Center(
              child: Text(
                'Aún no tienes reservaciones.',
                style: TextStyle(fontSize: 18),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: reservations.length,
            itemBuilder: (context, index) {
              return ReservationCard(reservation: reservations[index]);
            },
          );
        },
      ),
    );
  }
}