import 'package:hive/hive.dart';

part 'local_machine_model.g.dart';

@HiveType(typeId: 0)
class LocalMachineModel {
  @HiveField(0)
  String machineId;
  
  @HiveField(1)
  String ownerId;
  
  @HiveField(2)
  String name;
  
  @HiveField(3)
  String type;
  
  @HiveField(4)
  String description;
  
  @HiveField(5)
  List<String> imagePaths;  // Local path yoki asset path
  
  @HiveField(6)
  double pricePerDay;
  
  @HiveField(7)
  bool isAvailable;
  
  @HiveField(8)
  double latitude;
  
  @HiveField(9)
  double longitude;
  
  @HiveField(10)
  String locationAddress;
  
  @HiveField(11)
  String phoneNumber;
  
  @HiveField(12)
  DateTime createdAt;

  LocalMachineModel({
    required this.machineId,
    required this.ownerId,
    required this.name,
    required this.type,
    required this.description,
    required this.imagePaths,
    required this.pricePerDay,
    required this.isAvailable,
    required this.latitude,
    required this.longitude,
    required this.locationAddress,
    required this.phoneNumber,
    required this.createdAt,
  });
}