import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:surimbo_restaurantes/features/profile/presentation/providers/profile_provider.dart';
import 'package:surimbo_restaurantes/features/reservation/domain/entities/reservation.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/providers/reservation_provider.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/widgets/date_selector.dart';
import 'package:surimbo_restaurantes/features/reservation/presentation/widgets/time_selector.dart';
import 'package:uuid/uuid.dart';

class CreateReservationPage extends StatefulWidget {
  const CreateReservationPage({super.key});

  @override
  State<CreateReservationPage> createState() => _CreateReservationPageState();
}

class _CreateReservationPageState extends State<CreateReservationPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Estado local para el formulario
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  int _numberOfPeople = 1;
  String _selectedArea = 'Interior'; // Valor inicial debe coincidir con uno de la lista

  // La lógica para guardar la reservación
  void _submitReservation() async {
    // Primero, validar que los campos del formulario estén correctos
    if (_formKey.currentState!.validate()) {
      // Segundo, validar que la fecha y la hora hayan sido seleccionadas
      if (_selectedDate == null || _selectedTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Por favor, seleccione una fecha y una hora'),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }
      
      // Combinar la fecha y la hora en un único objeto DateTime
      final reservationDateTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      // Obtener el nombre del usuario desde el ProfileProvider
      final userName = context.read<ProfileProvider>().userProfile?.name;
      
      // Crear el objeto de la nueva reservación
      final newReservation = Reservation(
        folio: const Uuid().v4(), // Genera un ID/Folio único universal
        userName: (userName != null && userName.isNotEmpty) ? userName : 'Invitado',
        dateTime: reservationDateTime,
        numberOfPeople: _numberOfPeople,
        area: _selectedArea,
      );

      final provider = context.read<ReservationProvider>();
      final success = await provider.addNewReservation(newReservation);
      
      // Verificar si el widget todavía está montado antes de usar el context
      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('¡Reservación creada con éxito!'),
              backgroundColor: Colors.green,
            ),
          );
          // Regresar a la pantalla anterior si todo fue exitoso
          Navigator.of(context).pop();
        } else {
          // Mostrar el mensaje de error específico proporcionado por el provider
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(provider.errorMessage),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    // Escuchar el estado de carga para deshabilitar el botón mientras se procesa
    final isLoading = context.watch<ReservationProvider>().status == ReservationStatus.loading;
    
    return Scaffold(
      appBar: AppBar(title: const Text('Crear Reservación')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- WIDGETS REFACTORIZADOS EN ACCIÓN ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DateSelector(
                    selectedDate: _selectedDate,
                    onDateSelected: (date) {
                      setState(() {
                        _selectedDate = date;
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  TimeSelector(
                    selectedTime: _selectedTime,
                    onTimeSelected: (time) {
                      setState(() {
                        _selectedTime = time;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Selección de Personas
              Text('Número de personas: $_numberOfPeople', style: Theme.of(context).textTheme.titleMedium),
              Slider(
                value: _numberOfPeople.toDouble(),
                min: 1,
                max: 10,
                divisions: 9,
                label: _numberOfPeople.toString(),
                onChanged: (value) {
                  setState(() {
                    _numberOfPeople = value.toInt();
                  });
                },
              ),
              const SizedBox(height: 16),

              // Selección de Área
              DropdownButtonFormField<String>(
                value: _selectedArea,
                decoration: const InputDecoration(
                  labelText: 'Área del restaurante',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.deck_outlined)
                ),
                items: ['Interior', 'Terraza', 'Bar']
                    .map((zone) => DropdownMenuItem(value: zone, child: Text(zone)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedArea = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 32),

              // Botón de confirmación
              ElevatedButton.icon(
                onPressed: isLoading ? null : _submitReservation, // Deshabilitado si está cargando
                icon: isLoading 
                    ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white)) 
                    : const Icon(Icons.check_circle_outline),
                label: Text(isLoading ? 'Procesando...' : 'Confirmar Reservación'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: Theme.of(context).textTheme.titleMedium,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}