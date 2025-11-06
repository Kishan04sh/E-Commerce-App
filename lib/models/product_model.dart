class ProductModel {
  List<ProductData> productDataList;
  String message;
  String status;

  ProductModel({
    required this.productDataList,
    required this.message,
    required this.status,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    productDataList: (json["productDataList"] as List<dynamic>?)
        ?.map((x) => ProductData.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    message: json["message"] ?? '',
    status: json["status"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "productDataList":
    List<dynamic>.from(productDataList.map((x) => x.toJson())),
    "message": message,
    "status": status,
  };
}

class ProductData {
  String productImageURL;
  String brandName;
  String productId;
  String vendorId;
  String subCategoryId;
  String vendorName;
  String categoryName;
  String productName;
  String subCategoryName;
  String? productDiscount;
  String couponCode;
  String brandId;
  List<ProductVariant> productVariantList;
  String categoryId;
  String productDescription;

  ProductData({
    required this.productImageURL,
    required this.brandName,
    required this.productId,
    required this.vendorId,
    required this.subCategoryId,
    required this.vendorName,
    required this.categoryName,
    required this.productName,
    required this.subCategoryName,
    required this.productDiscount,
    required this.couponCode,
    required this.brandId,
    required this.productVariantList,
    required this.categoryId,
    required this.productDescription,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
    productImageURL: json["productImageURL"] ?? '',
    brandName: json["brandName"] ?? '',
    productId: json["productId"] ?? '',
    vendorId: json["vendorId"] ?? '',
    subCategoryId: json["subCategoryId"] ?? '',
    vendorName: json["vendorName"] ?? '',
    categoryName: json["categoryName"] ?? '',
    productName: json["productName"] ?? '',
    subCategoryName: json["subCategoryName"] ?? '',
    productDiscount: json["productDiscount"] ?? '',
    couponCode: json["couponCode"] ?? '',
    brandId: json["brandId"] ?? '',
    productVariantList: (json["productVariantList"] as List<dynamic>?)
        ?.map((x) => ProductVariant.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    categoryId: json["categoryId"] ?? '',
    productDescription: json["productDescription"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "productImageURL": productImageURL,
    "brandName": brandName,
    "productId": productId,
    "vendorId": vendorId,
    "subCategoryId": subCategoryId,
    "vendorName": vendorName,
    "categoryName": categoryName,
    "productName": productName,
    "subCategoryName": subCategoryName,
    "productDiscount" : productDiscount,
    "couponCode" : couponCode,
    "brandId": brandId,
    "productVariantList":
    List<dynamic>.from(productVariantList.map((x) => x.toJson())),
    "categoryId": categoryId,
    "productDescription": productDescription,
  };
}

class ProductVariant {
  List<VarientImgList> varientImgList;
  String productQuantity;
  dynamic breadth;
  dynamic length;
  dynamic weight;
  List<ProductAttrList> productAttrList;
  String variantId;
  String productPrice;
  String? skuId;
  dynamic height;

  ProductVariant({
    required this.varientImgList,
    required this.productQuantity,
    required this.breadth,
    required this.length,
    required this.weight,
    required this.productAttrList,
    required this.variantId,
    required this.productPrice,
    required this.skuId,
    required this.height,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> json) => ProductVariant(
    varientImgList: (json["varientImgList"] as List<dynamic>?)
        ?.map((x) => VarientImgList.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    productQuantity: json["productQuantity"] ?? '',
    breadth: json["breadth"] ?? 0.0,
    length: json["length"] ?? 0.0,
    weight: json["weight"] ?? 0.0,
    skuId: json["skuId"] ?? '',
    height: json["height"] ?? 0.0,
    productPrice: json["productPrice"] ?? '',
    productAttrList: (json["ProductAttrList"] as List<dynamic>?)
        ?.map((x) => ProductAttrList.fromJson(x as Map<String, dynamic>))
        .toList() ?? [],
    variantId: json["variantId"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "varientImgList":
    List<dynamic>.from(varientImgList.map((x) => x.toJson())),
    "productQuantity": productQuantity,
    "productPrice": productPrice,
    "breadth": breadth,
    "length": length,
    "weight": weight,
    "skuId" : skuId,
    "height": height,
    "ProductAttrList":
    List<dynamic>.from(productAttrList.map((x) => x.toJson())),
    "variantId": variantId,
  };
}


class ProductAttrList {
  String productVariantAttrValueId;
  String productAttrValueId;
  Attributes attributes;
  String variantId;

  ProductAttrList({
    required this.productVariantAttrValueId,
    required this.productAttrValueId,
    required this.attributes,
    required this.variantId,
  });

  factory ProductAttrList.fromJson(Map<String, dynamic> json) => ProductAttrList(
    productVariantAttrValueId: json["product_variant_attr_value_id"] ?? '',
    productAttrValueId: json["productAttrValueId"] ?? '',
    attributes: Attributes.fromJson(json["Attributes"] ?? {}),
    variantId: json["variantId"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "product_variant_attr_value_id": productVariantAttrValueId,
    "productAttrValueId": productAttrValueId,
    "Attributes": attributes.toJson(),
    "variantId": variantId,
  };
}

class Attributes {
  String attrId;
  String productAttrValueId;
  String attrKey;
  String attrValue;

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
  String variantImgId;
  String variantImgUrl;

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
