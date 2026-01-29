import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/vehicle_model.dart';
import '../../../data/models/booking_model.dart';
import '../../../data/providers.dart';

final vehicleDetailProvider = FutureProvider.family<Vehicle?, String>((ref, id) async {
  final repo = ref.watch(vehicleRepositoryProvider);
  return repo.getVehicleById(id);
});

class VehicleDetailScreen extends ConsumerWidget {
  final String vehicleId;

  const VehicleDetailScreen({super.key, required this.vehicleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicleAsync = ref.watch(vehicleDetailProvider(vehicleId));

    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: vehicleAsync.when(
        data: (vehicle) {
          if (vehicle == null) return const Center(child: Text('Vehicle not found'));
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: const Icon(Icons.directions_car, size: 100, color: Colors.grey),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(vehicle.name, style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text('\$${vehicle.pricePerDay.toStringAsFixed(0)} / day',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(vehicle.description),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      bottomNavigationBar: vehicleAsync.value != null
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: FilledButton(
                onPressed: () async {
                  final vehicle = vehicleAsync.value!;
                  // Mock Booking Logic: Book for 1 day starting tomorrow
                  final booking = Booking(
                    id: const Uuid().v4(),
                    vehicleId: vehicle.id,
                    renterId: 'user1', // Mock Renter
                    ownerId: vehicle.ownerId,
                    startDate: DateTime.now().add(const Duration(days: 1)),
                    endDate: DateTime.now().add(const Duration(days: 2)),
                    totalPrice: vehicle.pricePerDay,
                  );

                  final repo = ref.read(vehicleRepositoryProvider);
                  await repo.createBooking(booking);
                  
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking Confirmed!')));
                    context.go('/home'); // Go to bookings
                  }
                },
                child: const Text('Book This Car'),
              ),
            )
          : null,
    );
  }
}
