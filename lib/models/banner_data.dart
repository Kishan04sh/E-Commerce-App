class BannerData {
  final String imgURL;
  final String bannerId;
  final String description;
  final String title;
  final String status;

  BannerData({
    required this.imgURL,
    required this.bannerId,
    required this.description,
    required this.title,
    required this.status,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) {
    return BannerData(
      imgURL: json['imgURL'],
      bannerId: json['bannerId'],
      description: json['description'],
      title: json['title'],
      status: json['status'],
    );
  }
}
