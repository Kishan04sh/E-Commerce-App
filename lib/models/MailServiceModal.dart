
class MainServiceResponse {
  final String message;
  final List<MainServiceData> mainServiceDataList;
  final String status;

  MainServiceResponse({
    required this.message,
    required this.mainServiceDataList,
    required this.status,
  });

  factory MainServiceResponse.fromJson(Map<String, dynamic> json) {
    return MainServiceResponse(
      message: json['message'] ?? '',
      mainServiceDataList: (json['mainServiceDataList'] as List?)
          ?.map((data) => MainServiceData.fromJson(data))
          .toList() ??
          [],
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'mainServiceDataList': mainServiceDataList.map((data) => data.toJson()).toList(),
      'status': status,
    };
  }
}

class MainServiceData {
  final String image;
  final String mainServiceId;
  final String name;
  final String createdOn;

  MainServiceData({
    required this.image,
    required this.mainServiceId,
    required this.name,
    required this.createdOn,
  });

  factory MainServiceData.fromJson(Map<String, dynamic> json) {
    return MainServiceData(
      image: json['image'] ?? '',
      mainServiceId: json['mainServiceId'] ?? '',
      name: json['name'] ?? '',
      createdOn: json['createdOn'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'mainServiceId': mainServiceId,
      'name': name,
      'createdOn': createdOn,
    };
  }
}