class SubCategoryModel {
  final int id;
  final String name;
  final String? image;

  SubCategoryModel({
    required this.id,
    required this.name,
    this.image,
  });

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) {
    return SubCategoryModel(
      id: json['id'],
      name: json['name'] ?? '',
      image: json['image']?['src'],
    );
  }
}
