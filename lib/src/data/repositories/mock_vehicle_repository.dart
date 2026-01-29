import 'package:hive_flutter/hive_flutter.dart';
import 'package:vehicle_sharing_app/src/data/models/enums.dart';
import 'package:vehicle_sharing_app/src/data/models/user_model.dart';
import 'package:vehicle_sharing_app/src/data/models/vehicle_model.dart';
import 'package:vehicle_sharing_app/src/data/models/booking_model.dart';
import 'vehicle_repository.dart';

class MockVehicleRepository implements VehicleRepository {
  late Box<Vehicle> _vehicleBox;
  late Box<Booking> _bookingBox;
  late Box<User> _userBox;

  @override
  Future<void> init({String? testPath}) async {
    if (testPath != null) {
      Hive.init(testPath);
    } else {
      await Hive.initFlutter();
    }
    
    // Check if adapters are registered to avoid error 'There is already a TypeAdapter for typeId 0' in tests
    // But Hive doesn't expose easy check. We can catch error.
    try { Hive.registerAdapter(BookingStatusAdapter()); } catch (e) { /* ignore */ }
    try { Hive.registerAdapter(VehicleAdapter()); } catch (e) { /* ignore */ }
    try { Hive.registerAdapter(UserAdapter()); } catch (e) { /* ignore */ }
    try { Hive.registerAdapter(BookingAdapter()); } catch (e) { /* ignore */ }

    _vehicleBox = await Hive.openBox<Vehicle>('vehicles');
    _bookingBox = await Hive.openBox<Booking>('bookings');
    _userBox = await Hive.openBox<User>('users');

    await _seedData();
  }

  Future<void> _seedData() async {
    if (_vehicleBox.isEmpty) {
      // Add sample vehicles
      final v1 = Vehicle(
        id: 'v1',
        ownerId: 'owner1',
        name: 'Toyota Camry 2023',
        description: 'Smooth ride, perfect for city driving.',
        pricePerHour: 15.0,
        pricePerDay: 80.0,
        imageUrl: 'assets/camry.jpg',
      );
      final v2 = Vehicle(
        id: 'v2',
        ownerId: 'owner1',
        name: 'Honda CR-V',
        description: 'Spacious SUV for family trips.',
        pricePerHour: 20.0,
        pricePerDay: 100.0,
        imageUrl: 'assets/crv.jpg',
      );
      await _vehicleBox.addAll([v1, v2]);
    }
    
    if (_userBox.isEmpty) {
      await _userBox.add(User(id: 'user1', name: 'Demo Renter', email: 'renter@demo.com'));
      await _userBox.add(User(id: 'owner1', name: 'Demo Owner', email: 'owner@demo.com'));
    }
  }

  @override
  Future<List<Vehicle>> getAllVehicles() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate net delay
    return _vehicleBox.values.where((v) => v.isAvailable).toList();
  }

  @override
  Future<List<Vehicle>> getMyVehicles(String ownerId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _vehicleBox.values.where((v) => v.ownerId == ownerId).toList();
  }

  @override
  Future<Vehicle?> getVehicleById(String id) async {
    return _vehicleBox.get(id); // direct access usually fast, but keeping structure
  }

  @override
  Future<void> addVehicle(Vehicle vehicle) async {
    await _vehicleBox.put(vehicle.id, vehicle);
  }

  @override
  Future<void> createBooking(Booking booking) async {
    await _bookingBox.put(booking.id, booking);
  }

  @override
  Future<List<Booking>> getBookingsForUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _bookingBox.values.where((b) => b.renterId == userId).toList();
  }

  @override
  Future<List<Booking>> getBookingsForOwner(String ownerId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _bookingBox.values.where((b) => b.ownerId == ownerId).toList();
  }

  @override
  Future<void> updateBookingStatus(String bookingId, BookingStatus status) async {
    final booking = _bookingBox.get(bookingId);
    if (booking != null) {
      booking.status = status;
      await booking.save();
    }
  }
}
