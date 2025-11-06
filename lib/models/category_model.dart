class CategoryModel {
  final String imageName;
  final String imageUrl;
  final String categoryName;
  final String categoryId;

  CategoryModel({
    required this.imageName,
    required this.imageUrl,
    required this.categoryName,
    required this.categoryId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      imageName: json['imageName'],
      imageUrl: json['imageUrl'],
      categoryName: json['categoryName'],
      categoryId: json['categoryId'],
    );
  }
}
