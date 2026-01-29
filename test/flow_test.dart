import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:io';

import 'package:vehicle_sharing_app/src/data/models/enums.dart';
import 'package:vehicle_sharing_app/src/data/models/vehicle_model.dart';
import 'package:vehicle_sharing_app/src/data/models/booking_model.dart';

import 'package:vehicle_sharing_app/src/data/repositories/mock_vehicle_repository.dart';

void main() {
  test('Full Booking Flow Test', () async {
    // 1. Initialize Repo
    final repo = MockVehicleRepository();
    TestWidgetsFlutterBinding.ensureInitialized();
    
    // Use temp dir
    final tempDir = await Directory.systemTemp.createTemp();
    
    // Initialize properly for test
    await repo.init(testPath: tempDir.path);

    // Access private boxes via repo methods logic, but for setup we need to clean them.
    // Since boxes are private in repo, we can open them again here (Hive handles shared boxes).
    final vBox = await Hive.openBox<Vehicle>('vehicles');
    final bBox = await Hive.openBox<Booking>('bookings');
    
    // Clear previous
    await vBox.clear();
    await bBox.clear();

    // 2. Add Vehicle
    final newVehicle = Vehicle(
      id: 'test_car_1',
      ownerId: 'owner1',
      name: 'Test Car',
      description: 'Desc',
      pricePerHour: 10,
      pricePerDay: 100,
      imageUrl: '',
    );
    await repo.addVehicle(newVehicle); // Use Repo method!
    
    // Verify via Repo
    final vehicles = await repo.getAllVehicles();
    expect(vehicles.length, 1);
    expect(vehicles.first.id, 'test_car_1');

    // 3. Book It
    final booking = Booking(
      id: 'booking_1',
      vehicleId: 'test_car_1',
      renterId: 'renter1',
      ownerId: 'owner1',
      startDate: DateTime.now(),
      endDate: DateTime.now().add(const Duration(days: 1)),
      totalPrice: 100,
    );
    await repo.createBooking(booking);
    
    // 4. Verify Status via Repo
    final bookings = await repo.getBookingsForUser('renter1');
    expect(bookings.length, 1);
    expect(bookings.first.status, BookingStatus.booked);
    
    // 5. Cleanup
    try {
      await vBox.close(); // Don't delete from disk if other tests run, or do.
      await bBox.close();
      await Hive.deleteBoxFromDisk('vehicles');
      await Hive.deleteBoxFromDisk('bookings');
    } catch (e) {
      // ignore
    }
  });
}
