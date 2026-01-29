import 'package:hive/hive.dart';

part 'vehicle_model.g.dart';

@HiveType(typeId: 1)
class Vehicle extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String ownerId;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String description;
  @HiveField(4)
  final double pricePerHour;
  @HiveField(5)
  final double pricePerDay;
  @HiveField(6)
  final String imageUrl;
  @HiveField(7)
  final bool isAvailable;

  Vehicle({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.description,
    required this.pricePerHour,
    required this.pricePerDay,
    required this.imageUrl,
    this.isAvailable = true,
  });
}
