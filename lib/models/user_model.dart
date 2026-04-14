class UserModel {
  String userId;
  String name;
  String email;
  String phone;
  String userType; // 'owner' yoki 'farmer'
  String profileImage;
  DateTime createdAt;

  UserModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.userType,
    this.profileImage = '',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'userType': userType,
      'profileImage': profileImage,
      'createdAt': createdAt,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      userType: map['userType'] ?? 'farmer',
      profileImage: map['profileImage'] ?? '',
      createdAt: (map['createdAt'] as dynamic).toDate(),
    );
  }
}