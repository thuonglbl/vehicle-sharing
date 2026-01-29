import 'package:hive/hive.dart';

part 'enums.g.dart';

@HiveType(typeId: 0)
enum BookingStatus {
  @HiveField(0)
  booked,
  @HiveField(1)
  handover, // Owner is handing over
  @HiveField(2)
  received, // Renter received
  @HiveField(3)
  returned, // Renter returned
  @HiveField(4)
  completed, // Owner confirmed return
  @HiveField(5)
  cancelled
}

extension BookingStatusX on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.booked: return 'Booked';
      case BookingStatus.handover: return 'Ready for Handover';
      case BookingStatus.received: return 'Active (Received)';
      case BookingStatus.returned: return 'Returned';
      case BookingStatus.completed: return 'Completed';
      case BookingStatus.cancelled: return 'Cancelled';
    }
  }
}
