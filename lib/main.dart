import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart'; // <-- 1. IMPORTACIÓN NECESARIA
import 'package:provider/provider.dart';
import 'package:surimbo_restaurantes/core/navigation/app_router.dart';
import 'package:surimbo_restaurantes/core/theme/app_theme.dart';
import 'package:surimbo_restaurantes/data/hive_setup.dart';
import 'package:surimbo_restaurantes/features/menu/presentation/providers/menu_provider.dart';
import 'package:surimbo_restaurantes/features/profile/presentation/providers/profile_provider.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/providers/reservation_provider.dart';
import 'package:surimbo_restaurantes/injection_container.dart' as di;

void main() async {
  // Asegura la inicialización de los bindings de Flutter
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializa los datos de localización para el paquete intl
  await initializeDateFormatting('es_MX', null); // <-- 2. INICIALIZACIÓN CLAVE

  // Inicializa Hive
  await HiveSetup.init();
  
  // Inicializa la inyección de dependencias
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => di.sl<ProfileProvider>()..loadProfile()),
        ChangeNotifierProvider(create: (_) => di.sl<MenuProvider>()..loadMenu()),
        ChangeNotifierProvider(create: (_) => di.sl<ReservationProvider>()..loadReservations()),
      ],
      child: Consumer<ProfileProvider>(
        builder: (context, profileProvider, child) {
          return MaterialApp.router(
            title: 'Surimbo Restaurantes',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: profileProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}