import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../vehicle/data/vehicle_providers.dart';

class MyVehiclesScreen extends ConsumerWidget {
  const MyVehiclesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Hardcoded ownerId for demo
    final myVehiclesAsync = ref.watch(myVehiclesProvider('owner1'));

    return Scaffold(
      appBar: AppBar(title: const Text('My Vehicles')),
      body: myVehiclesAsync.when(
        data: (vehicles) {
          if (vehicles.isEmpty) return const Center(child: Text('You have no vehicles listed.'));
          return ListView.builder(
            itemCount: vehicles.length,
            itemBuilder: (context, index) {
              final vehicle = vehicles[index];
              return ListTile(
                leading: const Icon(Icons.car_rental),
                title: Text(vehicle.name),
                subtitle: Text('\$${vehicle.pricePerDay}/day - ${vehicle.isAvailable ? 'Available' : 'Rented'}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Navigate to edit or detail
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add_vehicle');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
