import 'package:hive/hive.dart';
import 'enums.dart';

part 'booking_model.g.dart';

@HiveType(typeId: 3)
class Booking extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String vehicleId;
  @HiveField(2)
  final String renterId;
  @HiveField(3)
  final String ownerId;
  @HiveField(4)
  final DateTime startDate;
  @HiveField(5)
  final DateTime endDate;
  @HiveField(6)
  final double totalPrice;
  @HiveField(7)
  BookingStatus status;

  Booking({
    required this.id,
    required this.vehicleId,
    required this.renterId,
    required this.ownerId,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    this.status = BookingStatus.booked,
  });
}
