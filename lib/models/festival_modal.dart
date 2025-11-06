

// FestivalModal class
class FestivalModal {
  final List<FestivalDataList> festivalDataList;
  final String actionStatus;
  final String message;

  FestivalModal({
    required this.festivalDataList,
    required this.actionStatus,
    required this.message,
  });

  factory FestivalModal.fromJson(Map<String, dynamic> json) {
    return FestivalModal(
      festivalDataList: (json['festivalDataList'] as List? ?? [])
          .map((i) => FestivalDataList.fromJson(i as Map<String, dynamic>))
          .toList(),
      actionStatus: json['actionStatus'] ?? '',
      message: json['message'] ?? '',
    );
  }
}

// FestivalDataList class
class FestivalDataList {
  final String festivalTitle;
  final String festivalBannerImg;
  final DateTime endDate;
  final String festivalBannerId;
  final DateTime startDate;
  final List<FestivalList> festivalList;

  FestivalDataList({
    required this.festivalTitle,
    required this.festivalBannerImg,
    required this.endDate,
    required this.festivalBannerId,
    required this.startDate,
    required this.festivalList,
  });

  factory FestivalDataList.fromJson(Map<String, dynamic> json) {
    return FestivalDataList(
      festivalTitle: json['festivalTitle'] ?? '',
      festivalBannerImg: json['festivalBannerImg'] ?? '',
      endDate: DateTime.parse(json['endDate'] ?? DateTime.now().toIso8601String()),
      festivalBannerId: json['festivalBannerId'] ?? '',
      startDate: DateTime.parse(json['startDate'] ?? DateTime.now().toIso8601String()),
      festivalList: (json['festivalList'] as List? ?? [])
          .map((i) => FestivalList.fromJson(i as Map<String, dynamic>))
          .toList(),
    );
  }
}

// FestivalList class
class FestivalList {
  final String vendorAddr;
  final String productImageUrl;
  final String brandName;
  final String productId;
  final String categoryImage;
  final String festivalId;
  final String vendorId;
  final String subCategoryId;
  final String vendorName;
  final String categoryName;
  final String productName;
  final String vendorAddrPin;
  final String subCategoryName;
  final String subCategoryImage;
  final String brandId;
  final String productDiscount;
  final String vendorContactNo;
  final String couponCode;
  final List<ProductVariantList> productVariantList;
  final String productDescription;
  final String productPrice;
  final String categoryId;
  final String productType;

  FestivalList({
    required this.vendorAddr,
    required this.productImageUrl,
    required this.brandName,
    required this.productId,
    required this.categoryImage,
    required this.festivalId,
    required this.vendorId,
    required this.subCategoryId,
    required this.vendorName,
    required this.categoryName,
    required this.productName,
    required this.vendorAddrPin,
    required this.subCategoryName,
    required this.subCategoryImage,
    required this.brandId,
    required this.productDiscount,
    required this.vendorContactNo,
    required this.couponCode,
    required this.productVariantList,
    required this.productDescription,
    required this.productPrice,
    required this.categoryId,
    required this.productType,
  });

  factory FestivalList.fromJson(Map<String, dynamic> json) {
    return FestivalList(
      vendorAddr: json['vendorAddr'] ?? '',
      productImageUrl: json['productImageURL'] ?? '',
      brandName: json['brandName'] ?? '',
      productId: json['productId'] ?? '',
      categoryImage: json['categoryImage'] ?? '',
      festivalId: json['festivalId'] ?? '',
      vendorId: json['vendorId'] ?? '',
      subCategoryId: json['subCategoryId'] ?? '',
      vendorName: json['vendorName'] ?? '',
      categoryName: json['categoryName'] ?? '',
      productName: json['productName'] ?? '',
      vendorAddrPin: json['vendorAddrPin'] ?? '',
      subCategoryName: json['subCategoryName'] ?? '',
      subCategoryImage: json['subCategoryImage'] ?? '',
      brandId: json['brandId'] ?? '',
      productDiscount: json['productDiscount'] ?? '',
      vendorContactNo: json['vendorContactNo'] ?? '',
      couponCode: json['couponCode'] ?? '',
      productVariantList: (json['productVariantList'] as List? ?? [])
          .map((i) => ProductVariantList.fromJson(i as Map<String, dynamic>))
          .toList(),
      productDescription: json['productDescription'] ?? '',
      productPrice: json['productPrice'] ?? '',
      categoryId: json['categoryId'] ?? '',
      productType: json['productType'] ?? '',
    );
  }
}

// ProductVariantList class
class ProductVariantList {
  final List<VarientImgList> varientImgList;
  final String quantity;
  final int breadth;
  final int length;
  final int weight;
  final List<ProductAttrList> productAttrList;
  final VariantId variantId;
  final String productPrice;
  final String skuId;
  final int height;

  ProductVariantList({
    required this.varientImgList,
    required this.quantity,
    required this.breadth,
    required this.length,
    required this.weight,
    required this.productAttrList,
    required this.variantId,
    required this.productPrice,
    required this.skuId,
    required this.height,
  });

  factory ProductVariantList.fromJson(Map<String, dynamic> json) {
    return ProductVariantList(
      varientImgList: (json['varientImgList'] as List? ?? [])
          .map((i) => VarientImgList.fromJson(i as Map<String, dynamic>))
          .toList(),
      quantity: json['quantity'] ?? '',
      breadth: (json['breadth'] as num?)?.toInt() ?? 0,
      length: (json['length'] as num?)?.toInt() ?? 0,
      weight: (json['weight'] as num?)?.toInt() ?? 0,
      productAttrList: (json['ProductAttrList'] as List? ?? [])
          .map((i) => ProductAttrList.fromJson(i as Map<String, dynamic>))
          .toList(),
      variantId: VariantId.values.firstWhere(
              (e) => e.toString().split('.').last == json['variantId'],
          orElse: () => VariantId.VARIANT_HU9_AN0_UF5_EGB),
      productPrice: json['productPrice'] ?? '',
      skuId: json['skuId'] ?? '',
      height: (json['height'] as num?)?.toInt() ?? 0,
    );
  }
}

// ProductAttrList class
class ProductAttrList {
  final String productVariantAttrValueId;
  final String productAttrValueId;
  final Attributes attributes;
  final VariantId variantId;

  ProductAttrList({
    required this.productVariantAttrValueId,
    required this.productAttrValueId,
    required this.attributes,
    required this.variantId,
  });

  factory ProductAttrList.fromJson(Map<String, dynamic> json) {
    return ProductAttrList(
      productVariantAttrValueId: json['product_variant_attr_value_id'] ?? '',
      productAttrValueId: json['productAttrValueId'] ?? '',
      attributes: Attributes.fromJson(json['Attributes'] as Map<String, dynamic>),
      variantId: VariantId.values.firstWhere(
              (e) => e.toString().split('.').last == json['variantId'],
          orElse: () => VariantId.VARIANT_HU9_AN0_UF5_EGB),
    );
  }
}

// Attributes class
class Attributes {
  final String attrId;
  final String productAttrValueId;
  final String attrKey;
  final String attrValue;

  Attributes({
    required this.attrId,
    required this.productAttrValueId,
    required this.attrKey,
    required this.attrValue,
  });

  factory Attributes.fromJson(Map<String, dynamic> json) {
    return Attributes(
      attrId: json['attrId'] ?? '',
      productAttrValueId: json['productAttrValueId'] ?? '',
      attrKey: json['attrKey'] ?? '',
      attrValue: json['attrValue'] ?? '',
    );
  }
}

// VarientImgList class
class VarientImgList {
  final String variantImgId;
  final String variantImgUrl;

  VarientImgList({
    required this.variantImgId,
    required this.variantImgUrl,
  });

  factory VarientImgList.fromJson(Map<String, dynamic> json) {
    return VarientImgList(
      variantImgId: json['variantImgId'] ?? '',
      variantImgUrl: json['variantImgURL'] ?? '',
    );
  }
}

// VariantId enum
enum VariantId {
  VARIANT_HU9_AN0_UF5_EGB,
  VARIANT_O16_O2_DN9_Q_GG_G,
}
