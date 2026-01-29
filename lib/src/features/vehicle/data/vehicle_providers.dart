import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/providers.dart';
import '../../../data/models/vehicle_model.dart';

final vehicleListProvider = FutureProvider<List<Vehicle>>((ref) async {
  final repo = ref.watch(vehicleRepositoryProvider);
  return repo.getAllVehicles();
});

final myVehiclesProvider = FutureProvider.family<List<Vehicle>, String>((ref, ownerId) async {
  final repo = ref.watch(vehicleRepositoryProvider);
  return repo.getMyVehicles(ownerId);
});
