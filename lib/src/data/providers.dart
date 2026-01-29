import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'repositories/vehicle_repository.dart';

// Singleton instance of the repository
final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  throw UnimplementedError('Provider was not overridden');
});
