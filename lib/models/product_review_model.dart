class ProductReview {
  final int id;
  final DateTime? dateCreated;
  final int productId;
  final String productName;
  final String status;
  final String reviewer;
  final String reviewerEmail;
  final String review;
  final int rating;
  final bool verified;
  final Map<String, String> reviewerAvatarUrls;

  ProductReview({
    required this.id,
    required this.dateCreated,
    required this.productId,
    required this.productName,
    required this.status,
    required this.reviewer,
    required this.reviewerEmail,
    required this.review,
    required this.rating,
    required this.verified,
    required this.reviewerAvatarUrls,
  });

  factory ProductReview.fromJson(Map<String, dynamic> json) {
    return ProductReview(
      id: json['id'] ?? 0,
      dateCreated: DateTime.tryParse(json['date_created'] ?? ''),
      productId: json['product_id'] ?? 0,
      productName: json['product_name'] ?? '',
      status: json['status'] ?? '',
      reviewer: json['reviewer'] ?? '',
      reviewerEmail: json['reviewer_email'] ?? '',
      review: json['review'] ?? '',
      rating: json['rating'] ?? 0,
      verified: json['verified'] ?? false,
      reviewerAvatarUrls:
      (json['reviewer_avatar_urls'] as Map<String, dynamic>? ?? {})
          .map((k, v) => MapEntry(k, v.toString())),
    );
  }
}
