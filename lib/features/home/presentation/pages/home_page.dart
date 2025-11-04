import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:surimbo_restaurantes/features/home/presentation/widgets/home_menu_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(Icons.restaurant_menu, size: 64, color: colorScheme.onPrimaryContainer),
                    const SizedBox(height: 16),
                    Text(
                      'Bienvenido a Surimbo',
                      style: textTheme.headlineMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'La mejor experiencia culinaria, ahora al alcance de tu mano. Reserva tu mesa y disfruta.',
                      style: textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    HomeMenuCard(
                      icon: Icons.calendar_month,
                      label: 'Reservar Mesa',
                      onTap: () => context.go('/create-reservation'),
                    ),
                    HomeMenuCard(
                      icon: Icons.list_alt_rounded,
                      label: 'Mis Reservaciones',
                      onTap: () => context.go('/my-reservations'),
                    ),
                    HomeMenuCard(
                      icon: Icons.menu_book,
                      label: 'Menú',
                      onTap: () => context.go('/menu'),
                    ),
                    HomeMenuCard(
                      icon: Icons.person_outline,
                      label: 'Perfil',
                      onTap: () => context.go('/profile'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}