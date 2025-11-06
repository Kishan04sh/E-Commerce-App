class TopDealData {
  final String brandName;
  final String categoryImage;
  final double actualPrice;
  final List<TopDealVariant> topDealVariantList;
  final String topDealDate;
  final String vendorId;
  final String subCategoryId;
  final String vendorName;
  final String categoryName;
  final String createdOn;
  final String productName;
  final String subCategoryName;
  final String subCategoryImage;
  final String productImage;
  final String brandId;
  final String productDiscount;
  final String topDealId;
  final String categoryId;
  final String productDescription;
  final String productPrice;
  final String status;
  final List<VariantImage> imgList;

  TopDealData({
    required this.brandName,
    required this.categoryImage,
    required this.actualPrice,
    required this.topDealVariantList,
    required this.topDealDate,
    required this.vendorId,
    required this.subCategoryId,
    required this.vendorName,
    required this.categoryName,
    required this.createdOn,
    required this.productName,
    required this.subCategoryName,
    required this.subCategoryImage,
    required this.productImage,
    required this.brandId,
    required this.productDiscount,
    required this.topDealId,
    required this.categoryId,
    required this.productDescription,
    required this.productPrice,
    required this.status,
    required this.imgList,
  });

  factory TopDealData.fromJson(Map<String, dynamic> json) {
    List<TopDealVariant> variantList = json['topDealVariantList'] != null
        ? (json['topDealVariantList'] as List).map((i) => TopDealVariant.fromJson(i)).toList()
        : <TopDealVariant>[];

    List<VariantImage> imgList = json['imgList'] != null
        ? (json['imgList'] as List).map((i) => VariantImage.fromJson(i)).toList()
        : <VariantImage>[];

    double parseDouble(dynamic value) {
      if (value is double) {
        return value;
      } else if (value is int) {
        return value.toDouble();
      } else if (value is String) {
        return double.tryParse(value) ?? 0.0;
      } else {
        throw Exception('Unexpected value type for price');
      }
    }

    return TopDealData(
      brandName: json['brandName'] ?? '',
      categoryImage: json['categoryImage'] ?? '',
      actualPrice: parseDouble(json['actualPrice']),
      topDealVariantList: variantList,
      topDealDate: json['topDealDate'] ?? '',
      vendorId: json['vendorId'] ?? '',
      subCategoryId: json['subCategoryId'] ?? '',
      vendorName: json['vendorName'] ?? '',
      categoryName: json['categoryName'] ?? '',
      createdOn: json['createdOn'] ?? '',
      productName: json['productName'] ?? '',
      subCategoryName: json['subCategoryName'] ?? '',
      subCategoryImage: json['subCategoryImage'] ?? '',
      productImage: json['productImage'] ?? '',
      brandId: json['brandId'] ?? '',
      productDiscount: json['productDiscount'] ?? '',
      topDealId: json['topDealId'] ?? '',
      categoryId: json['categoryId'] ?? '',
      productDescription: json['productDescription'] ?? '',
      productPrice: json['productPrice'] ?? '',
      status: json['status'] ?? '',
      imgList: imgList,
    );
  }
}

class TopDealVariant {
  final String attrId;
  final String attrKey;
  final String vendorId;
  final String variantId;
  final String attrValue;

  TopDealVariant({
    required this.attrId,
    required this.attrKey,
    required this.vendorId,
    required this.variantId,
    required this.attrValue,
  });

  factory TopDealVariant.fromJson(Map<String, dynamic> json) {
    return TopDealVariant(
      attrId: json['attrId'] ?? '',
      attrKey: json['attrKey'] ?? '',
      vendorId: json['vendorId'] ?? '',
      variantId: json['variantId'] ?? '',
      attrValue: json['attrValue'] ?? '',
    );
  }
}

class VariantImage {
  final String variantImgId;
  final String variantImg;

  VariantImage({
    required this.variantImgId,
    required this.variantImg,
  });

  factory VariantImage.fromJson(Map<String, dynamic> json) {
    return VariantImage(
      variantImgId: json['variantImgId'] ?? '',
      variantImg: json['variantImg'] ?? '',
    );
  }
}

class TopDealResponse {
  final List<TopDealData> topDealDataList;
  final String message;
  final String status;

  TopDealResponse({
    required this.topDealDataList,
    required this.message,
    required this.status,
  });

  factory TopDealResponse.fromJson(Map<String, dynamic> json) {
    List<TopDealData> dataList = json['topDealDataList'] != null
        ? (json['topDealDataList'] as List).map((i) => TopDealData.fromJson(i)).toList()
        : <TopDealData>[];

    return TopDealResponse(
      topDealDataList: dataList,
      message: json['message'] ?? '',
      status: json['status'] ?? '',
    );
  }
}
