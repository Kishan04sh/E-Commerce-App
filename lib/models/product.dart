class WatchlistProduct {
  final ProductDataList productDataList;
  final String message;
  final String status;

  WatchlistProduct({
    required this.productDataList,
    required this.message,
    required this.status,
  });

  factory WatchlistProduct.fromJson(Map<String, dynamic> json) => WatchlistProduct(
    productDataList: ProductDataList.fromJson(json["productDataList"]),
    message: json["message"] ?? '',
    status: json["status"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "productDataList": productDataList.toJson(),
    "message": message,
    "status": status,
  };
}

class ProductDataList {
  final String productImageUrl;
  final String brandName;
  final String productId;
  final String vendorId;
  final String subCategoryId;
  final String vendorName;
  final String categoryName;
  final String productName;
  final String subCategoryName;
  final String brandId;
  final dynamic productDiscount;
  final String couponCode;
  final List<ProductVariantList> productVariantList;
  final String categoryId;
  final String productDescription;

  ProductDataList({
    required this.productImageUrl,
    required this.brandName,
    required this.productId,
    required this.vendorId,
    required this.subCategoryId,
    required this.vendorName,
    required this.categoryName,
    required this.productName,
    required this.subCategoryName,
    required this.brandId,
    this.productDiscount,
    required this.couponCode,
    required this.productVariantList,
    required this.categoryId,
    required this.productDescription,
  });

  factory ProductDataList.fromJson(Map<String, dynamic> json) => ProductDataList(
    productImageUrl: json["productImageURL"] ?? '',
    brandName: json["brandName"] ?? '',
    productId: json["productId"] ?? '',
    vendorId: json["vendorId"] ?? '',
    subCategoryId: json["subCategoryId"] ?? '',
    vendorName: json["vendorName"] ?? '',
    categoryName: json["categoryName"] ?? '',
    productName: json["productName"] ?? '',
    subCategoryName: json["subCategoryName"] ?? '',
    brandId: json["brandId"] ?? '',
    productDiscount: json["productDiscount"],
    couponCode: json["couponCode"] ?? '',
    productVariantList: (json["productVariantList"] as List<dynamic>?)
        ?.map((x) => ProductVariantList.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    categoryId: json["categoryId"] ?? '',
    productDescription: json["productDescription"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "productImageURL": productImageUrl,
    "brandName": brandName,
    "productId": productId,
    "vendorId": vendorId,
    "subCategoryId": subCategoryId,
    "vendorName": vendorName,
    "categoryName": categoryName,
    "productName": productName,
    "subCategoryName": subCategoryName,
    "brandId": brandId,
    "productDiscount": productDiscount,
    "couponCode": couponCode,
    "productVariantList": List<dynamic>.from(productVariantList.map((x) => x.toJson())),
    "categoryId": categoryId,
    "productDescription": productDescription,
  };
}

class ProductVariantList {
  final List<VarientImgList> varientImgList;
  final String productQuantity;
  final dynamic breadth;
  final dynamic length;
  final dynamic weight;
  final List<ProductAttrList> productAttrList;
  final String variantId;
  final String productPrice;
  final String skuId;
  final dynamic height;

  ProductVariantList({
    required this.varientImgList,
    required this.productQuantity,
    this.breadth,
    this.length,
    this.weight,
    required this.productAttrList,
    required this.variantId,
    required this.productPrice,
    required this.skuId,
    this.height,
  });

  factory ProductVariantList.fromJson(Map<String, dynamic> json) => ProductVariantList(
    varientImgList: (json["varientImgList"] as List<dynamic>?)
        ?.map((x) => VarientImgList.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    productQuantity: json["productQuantity"] ?? '',
    breadth: json["breadth"],
    length: json["length"],
    weight: json["weight"],
    productAttrList: (json["ProductAttrList"] as List<dynamic>?)
        ?.map((x) => ProductAttrList.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    variantId: json["variantId"] ?? '',
    productPrice: json["productPrice"] ?? '',
    skuId: json["skuId"] ?? '',
    height: json["height"],
  );

  Map<String, dynamic> toJson() => {
    "varientImgList": List<dynamic>.from(varientImgList.map((x) => x.toJson())),
    "productQuantity": productQuantity,
    "breadth": breadth,
    "length": length,
    "weight": weight,
    "ProductAttrList": List<dynamic>.from(productAttrList.map((x) => x.toJson())),
    "variantId": variantId,
    "productPrice": productPrice,
    "skuId": skuId,
    "height": height,
  };
}

class ProductAttrList {
  final String productVariantAttrValueId;
  final String productAttrValueId;
  final Attributes attributes;
  final String variantId;

  ProductAttrList({
    required this.productVariantAttrValueId,
    required this.productAttrValueId,
    required this.attributes,
    required this.variantId,
  });

  factory ProductAttrList.fromJson(Map<String, dynamic> json) => ProductAttrList(
    productVariantAttrValueId: json["productVariantAttrValueId"] ?? '',
    productAttrValueId: json["productAttrValueId"] ?? '',
    attributes: Attributes.fromJson(json["Attributes"]),
    variantId: json["variantId"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "productVariantAttrValueId": productVariantAttrValueId,
    "productAttrValueId": productAttrValueId,
    "Attributes": attributes.toJson(),
    "variantId": variantId,
  };
}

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

  factory Attributes.fromJson(Map<String, dynamic> json) => Attributes(
    attrId: json["attrId"] ?? '',
    productAttrValueId: json["productAttrValueId"] ?? '',
    attrKey: json["attrKey"] ?? '',
    attrValue: json["attrValue"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "attrId": attrId,
    "productAttrValueId": productAttrValueId,
    "attrKey": attrKey,
    "attrValue": attrValue,
  };
}

class VarientImgList {
  final String variantImgId;
  final String variantImgUrl;

  VarientImgList({
    required this.variantImgId,
    required this.variantImgUrl,
  });

  factory VarientImgList.fromJson(Map<String, dynamic> json) => VarientImgList(
    variantImgId: json["variantImgId"] ?? '',
    variantImgUrl: json["variantImgURL"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "variantImgId": variantImgId,
    "variantImgURL": variantImgUrl,
  };
}
