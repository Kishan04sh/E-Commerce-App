class SubServicesDetails {
  List<ServiceDataList> serviceDataList;
  String message;
  String status;

  SubServicesDetails({
    required this.serviceDataList,
    required this.message,
    required this.status,
  });

  factory SubServicesDetails.fromJson(Map<String, dynamic> json) {
    return SubServicesDetails(
      serviceDataList: (json['serviceDataList'] as List<dynamic>?)
          ?.map((item) => ServiceDataList.fromJson(item as Map<String, dynamic>))
          .toList() ?? [],
      message: json['message'] ?? '',
      status: json['status'] ?? '',
    );
  }
}

class ServiceDataList {
  String pincode;
  String image;
  String mainServiceId;
  String address;
  String city;
  String mobile;
  List<AttributeDataList> attributeDataList;
  String activeStatus;
  String mainServiceImage;
  String name;
  String subServiceImage;
  String mainServiceName;
  String subServiceName;
  String state;
  String serviceId;
  String email;
  String subServiceId;

  ServiceDataList({
    required this.pincode,
    required this.image,
    required this.mainServiceId,
    required this.address,
    required this.city,
    required this.mobile,
    required this.attributeDataList,
    required this.activeStatus,
    required this.mainServiceImage,
    required this.name,
    required this.subServiceImage,
    required this.mainServiceName,
    required this.subServiceName,
    required this.state,
    required this.serviceId,
    required this.email,
    required this.subServiceId,
  });

  factory ServiceDataList.fromJson(Map<String, dynamic> json) {
    return ServiceDataList(
      pincode: json['pincode'] ?? '',
      image: json['image'] ?? '',
      mainServiceId: json['mainServiceId'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      mobile: json['mobile'] ?? '',
      attributeDataList: (json['attributeDataList'] as List<dynamic>?)
          ?.map((item) => AttributeDataList.fromJson(item as Map<String, dynamic>))
          .toList() ?? [],
      activeStatus: json['activeStatus'] ?? '',
      mainServiceImage: json['mainServiceImage'] ?? '',
      name: json['name'] ?? '',
      subServiceImage: json['subServiceImage'] ?? '',
      mainServiceName: json['mainServiceName'] ?? '',
      subServiceName: json['subServiceName'] ?? '',
      state: json['state'] ?? '',
      serviceId: json['serviceId'] ?? '',
      email: json['email'] ?? '',
      subServiceId: json['subServiceId'] ?? '',
    );
  }
}

class AttributeDataList {
  String attributeId;
  String attributeType;
  List<Value> values;
  String name;
  String saveAttributeId;
  String value;
  String subServiceId;

  AttributeDataList({
    required this.attributeId,
    required this.attributeType,
    required this.values,
    required this.name,
    required this.saveAttributeId,
    required this.value,
    required this.subServiceId,
  });

  factory AttributeDataList.fromJson(Map<String, dynamic> json) {
    return AttributeDataList(
      attributeId: json['attributeId'] ?? '',
      attributeType: json['attributeType'] ?? '',
      values: (json['values'] as List<dynamic>?)
          ?.map((item) => Value.fromJson(item as Map<String, dynamic>))
          .toList() ?? [],
      name: json['name'] ?? '',
      saveAttributeId: json['saveAttributeId'] ?? '',
      value: json['value'] ?? '',
      subServiceId: json['subServiceId'] ?? '',
    );
  }
}

class Value {
  String attributeId;
  String attributeValueId;
  String value;

  Value({
    required this.attributeId,
    required this.attributeValueId,
    required this.value,
  });

  factory Value.fromJson(Map<String, dynamic> json) {
    return Value(
      attributeId: json['attributeId'] ?? '',
      attributeValueId: json['attributeValueId'] ?? '',
      value: json['value'] ?? '',
    );
  }
}
