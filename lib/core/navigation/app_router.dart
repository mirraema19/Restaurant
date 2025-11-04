import 'package:go_router/go_router.dart';
import 'package:surimbo_restaurantes/features/home/presentation/pages/home_page.dart';
import 'package:surimbo_restaurantes/features/menu/presentation/pages/menu_page.dart';
import 'package:surimbo_restaurantes/features/profile/presentation/pages/profile_page.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/pages/create_reservation_page.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/pages/my_reservations_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
        routes: [
          GoRoute(
            path: 'create-reservation',
            builder: (context, state) => const CreateReservationPage(),
          ),
          GoRoute(
            path: 'my-reservations',
            builder: (context, state) => const MyReservationsPage(),
          ),
          GoRoute(
            path: 'menu',
            builder: (context, state) => const MenuPage(),
          ),
          GoRoute(
            path: 'profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),
    ],
  );
}