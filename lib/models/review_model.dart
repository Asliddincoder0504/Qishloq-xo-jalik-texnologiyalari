class ReviewModel {
  String reviewId;
  String userId;
  String machineId;
  double rating;
  String comment;
  DateTime createdAt;

  ReviewModel({
    required this.reviewId,
    required this.userId,
    required this.machineId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'reviewId': reviewId,
      'userId': userId,
      'machineId': machineId,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt,
    };
  }

  factory ReviewModel.fromMap(Map<String, dynamic> map) {
    return ReviewModel(
      reviewId: map['reviewId'] ?? '',
      userId: map['userId'] ?? '',
      machineId: map['machineId'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      comment: map['comment'] ?? '',
      createdAt: (map['createdAt'] as dynamic).toDate(),
    );
  }
}