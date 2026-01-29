import '../models/vehicle_model.dart';
import '../models/booking_model.dart';
import '../models/enums.dart';

abstract class VehicleRepository {
  Future<void> init();
  
  // Vehicle Methods
  Future<List<Vehicle>> getAllVehicles();
  Future<List<Vehicle>> getMyVehicles(String ownerId);
  Future<Vehicle?> getVehicleById(String id);
  Future<void> addVehicle(Vehicle vehicle);
  
  // Booking Methods
  Future<void> createBooking(Booking booking);
  Future<List<Booking>> getBookingsForUser(String userId); // Renter
  Future<List<Booking>> getBookingsForOwner(String ownerId); // Owner
  Future<void> updateBookingStatus(String bookingId, BookingStatus status);
}
