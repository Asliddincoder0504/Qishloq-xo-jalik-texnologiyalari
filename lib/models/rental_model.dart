class RentalModel {
  String rentalId;
  String userId;
  String ownerId;
  String machineId;
  DateTime startDate;
  DateTime endDate;
  double totalPrice;
  String status; // 'pending', 'confirmed', 'active', 'completed', 'cancelled'
  DateTime createdAt;

  RentalModel({
    required this.rentalId,
    required this.userId,
    required this.ownerId,
    required this.machineId,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'rentalId': rentalId,
      'userId': userId,
      'ownerId': ownerId,
      'machineId': machineId,
      'startDate': startDate,
      'endDate': endDate,
      'totalPrice': totalPrice,
      'status': status,
      'createdAt': createdAt,
    };
  }

  factory RentalModel.fromMap(Map<String, dynamic> map) {
    return RentalModel(
      rentalId: map['rentalId'] ?? '',
      userId: map['userId'] ?? '',
      ownerId: map['ownerId'] ?? '',
      machineId: map['machineId'] ?? '',
      startDate: (map['startDate'] as dynamic).toDate(),
      endDate: (map['endDate'] as dynamic).toDate(),
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      status: map['status'] ?? 'pending',
      createdAt: (map['createdAt'] as dynamic).toDate(),
    );
  }
}