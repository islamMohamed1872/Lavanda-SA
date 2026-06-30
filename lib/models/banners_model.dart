class BannersResponse {
  final String status;
  final String message;
  final List<BannerModel> banners;

  BannersResponse({
    required this.status,
    required this.message,
    required this.banners,
  });

  factory BannersResponse.fromJson(Map<String, dynamic> json) {
    return BannersResponse(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      banners: (json['data'] as List<dynamic>)
          .map((e) => BannerModel.fromJson(e))
          .toList(),
    );
  }
}

class BannerModel {
  final String id;
  final String title;
  final String description;
  final String image;
  final String category;
  final String redirectType;
  final String redirectId;
  final String redirectInfo;

  BannerModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.category,
    required this.redirectType,
    required this.redirectId,
    required this.redirectInfo,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['featured_image'] ?? '',
      category: json['category'] ?? '',
      redirectType: json['redirect_type'] ?? '',
      redirectId: json['redirect_id'] ?? '',
      redirectInfo: json['redirect_info'] ?? '',
    );
  }
}