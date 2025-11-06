class AuctionProduct {
  final String auctionApprovalId;
  final String brandName;
  final String auctionImage;
  final String auctiontime;
  final String categoryImage;
  final String vendorId;
  final String subCategoryId;
  final String vendorName;
  final String categoryName;
  final String createdOn;
  final String productName;
  final String auctionDate;
  final String subCategoryName;
  final List<AuctionAttribute> auctionVariantList;
  final String auctionId;
  final String subCategoryImage;
  final String price;
  final String brandId;
  final String startTime;
  final String categoryId;
  final String productDescription;
  final List<Map<String, dynamic>> imgList;

  AuctionProduct({
    required this.auctionApprovalId,
    required this.brandName,
    required this.auctionImage,
    required this.auctiontime,
    required this.categoryImage,
    required this.vendorId,
    required this.subCategoryId,
    required this.vendorName,
    required this.categoryName,
    required this.createdOn,
    required this.productName,
    required this.auctionDate,
    required this.subCategoryName,
    required this.auctionVariantList,
    required this.auctionId,
    required this.subCategoryImage,
    required this.price,
    required this.brandId,
    required this.startTime,
    required this.categoryId,
    required this.productDescription,
    required this.imgList,
  });

  factory AuctionProduct.fromJson(Map<String, dynamic> json) {
    return AuctionProduct(
      auctionApprovalId: json['auctionApprovalId'] ?? '',
      brandName: json['brandName'] ?? '',
      auctionImage: json['auctionImage'] ?? '',
      auctiontime: json['auctiontime'] ?? '',
      categoryImage: json['categoryImage'] ?? '',
      vendorId: json['vendorId'] ?? '',
      subCategoryId: json['subCategoryId'] ?? '',
      vendorName: json['vendorName'] ?? '',
      categoryName: json['categoryName'] ?? '',
      createdOn: json['createdOn'] ?? '',
      productName: json['productName'] ?? '',
      auctionDate: json['auctionDate'] ?? '',
      subCategoryName: json['subCategoryName'] ?? '',
      auctionVariantList: (json['auctionVariantList'] as List<dynamic>?)
          ?.map((variant) => AuctionAttribute.fromJson(variant))
          .toList() ?? [],
      auctionId: json['auctionId'] ?? '',
      subCategoryImage: json['subCategoryImage'] ?? '',
      price: json['price'] ?? '',
      brandId: json['brandId'] ?? '',
      startTime: json['startTime'] ?? '',
      categoryId: json['categoryId'] ?? '',
      productDescription: json['productDescription'] ?? '',
      imgList: (json['imgList'] as List<dynamic>?)?.cast<Map<String, dynamic>>() ?? [],
    );
  }
}

class AuctionAttribute {
  final String attrId;
  final String productAttrValueId;
  final String attrKey;
  final String attrValue;

  AuctionAttribute({
    required this.attrId,
    required this.productAttrValueId,
    required this.attrKey,
    required this.attrValue,
  });

  factory AuctionAttribute.fromJson(Map<String, dynamic> json) {
    return AuctionAttribute(
      attrId: json['attrId'] ?? '',
      productAttrValueId: json['productAttrValueId'] ?? '',
      attrKey: json['attrKey'] ?? '',
      attrValue: json['attrValue'] ?? '',
    );
  }
}
