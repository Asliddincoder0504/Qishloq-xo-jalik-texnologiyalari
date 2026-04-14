import 'package:hive/hive.dart';

part 'local_user_model.g.dart';

@HiveType(typeId: 1)
class LocalUserModel {
  @HiveField(0)
  String userId;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String email;
  
  @HiveField(3)
  String phone;
  
  @HiveField(4)
  String userType; // 'owner' yoki 'farmer'
  
  @HiveField(5)
  String password; // Oddiy saqlash (real appda hashlash kerak)
  
  @HiveField(6)
  DateTime createdAt;

  LocalUserModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.userType,
    required this.password,
    required this.createdAt,
  });
}