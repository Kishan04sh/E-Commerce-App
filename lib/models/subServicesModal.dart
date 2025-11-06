class SubServiceResponse {
  final List<SubServiceData> subServiceDataList;
  final String message;
  final String status;

  SubServiceResponse({
    required this.subServiceDataList,
    required this.message,
    required this.status,
  });

  factory SubServiceResponse.fromJson(Map<String, dynamic> json) {
    return SubServiceResponse(
      subServiceDataList: (json['subServiceDataList'] as List)
          .map((data) => SubServiceData.fromJson(data))
          .toList(),
      message: json['message'],
      status: json['status'],
    );
  }
}


class SubServiceData {
  final String image;
  final String mainServiceId;
  final String mainServiceImage;
  final String name;
  final String mainServiceName;
  final String createdOn;
  final List<dynamic> attributeDataList; // Adjust type if attributes are known
  final String subServiceId;

  SubServiceData({
    required this.image,
    required this.mainServiceId,
    required this.mainServiceImage,
    required this.name,
    required this.mainServiceName,
    required this.createdOn,
    required this.attributeDataList,
    required this.subServiceId,
  });

  factory SubServiceData.fromJson(Map<String, dynamic> json) {
    return SubServiceData(
      image: json['image'] ?? '',
      mainServiceId: json['mainServiceId'] ?? '',
      mainServiceImage: json['mainServiceImage'] ?? '',
      name: json['name'] ?? '',
      mainServiceName: json['mainServiceName'] ?? '',
      createdOn: json['createdOn'] ?? '',
      attributeDataList: json['attributeDataList'] ?? [],
      subServiceId: json['subServiceId'] ?? '',
    );
  }
}
