class ProductByCategoryModel {
  List<ProductInfo> productInfoList;
  String message;
  String status;

  ProductByCategoryModel({
    required this.productInfoList,
    required this.message,
    required this.status,
  });

  factory ProductByCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductByCategoryModel(
      productInfoList: List<ProductInfo>.from(
        json["productInfoList"].map((x) => ProductInfo.fromJson(x)),
      ),
      message: json["message"],
      status: json["status"],
    );
  }
}

class ProductInfo {
  String productImageURL;
  String brandName;
  String productId;
  String vendorId;
  String subCategoryId;
  String vendorName;
  String categoryName;
  String createdOn;
  String productName;
  String subCategoryName;
  String brandId;
  List<ProductVariant> productVariantList;
  String categoryId;
  String productDescription;

  ProductInfo({
    required this.productImageURL,
    required this.brandName,
    required this.productId,
    required this.vendorId,
    required this.subCategoryId,
    required this.vendorName,
    required this.categoryName,
    required this.createdOn,
    required this.productName,
    required this.subCategoryName,
    required this.brandId,
    required this.productVariantList,
    required this.categoryId,
    required this.productDescription,
  });

  factory ProductInfo.fromJson(Map<String, dynamic> json) {
    return ProductInfo(
      productImageURL: json['productImageURL'],
      brandName: json['brandName'],
      productId: json['productId'],
      vendorId: json['vendorId'],
      subCategoryId: json['subCategoryId'],
      vendorName: json['vendorName'],
      categoryName: json['categoryName'],
      createdOn: json['createdOn'],
      productName: json['productName'],
      subCategoryName: json['subCategoryName'],
      brandId: json['brandId'],
      productVariantList: List<ProductVariant>.from(
        json['productVariantList'].map((variant) => ProductVariant.fromJson(variant)),
      ),
      categoryId: json['categoryId'],
      productDescription: json['productDescription'],
    );
  }
}

class ProductVariant {
  List<VarientImgList> varientImgList;
  String quantity;
  String price;
  List<ProductAttrList> productAttrList;
  String variantId;

  ProductVariant({
    required this.varientImgList,
    required this.quantity,
    required this.price,
    required this.productAttrList,
    required this.variantId,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> json) {
    return ProductVariant(
      varientImgList: List<VarientImgList>.from(
        json['varientImgList'].map((img) => VarientImgList.fromJson(img)),
      ),
      quantity: json['quantity'],
      price: json['price'],
      productAttrList: List<ProductAttrList>.from(
        json['productAttrList'].map((attr) => ProductAttrList.fromJson(attr)),
      ),
      variantId: json['variantId'],
    );
  }
}

class VarientImgList {
  String variantImgId;
  String variantImgURL;

  VarientImgList({
    required this.variantImgId,
    required this.variantImgURL,
  });

  factory VarientImgList.fromJson(Map<String, dynamic> json) {
    return VarientImgList(
      variantImgId: json['variantImgId'],
      variantImgURL: json['variantImgURL'],
    );
  }
}

class ProductAttrList {
  AttrValues attrValues;
  String productVariantAttrValueId;
  String productAttrValueId;
  String variantId;

  ProductAttrList({
    required this.attrValues,
    required this.productVariantAttrValueId,
    required this.productAttrValueId,
    required this.variantId,
  });

  factory ProductAttrList.fromJson(Map<String, dynamic> json) {
    return ProductAttrList(
      attrValues: AttrValues.fromJson(json['AttrValues']),
      productVariantAttrValueId: json['product_variant_attr_value_id'],
      productAttrValueId: json['productAttrValueId'],
      variantId: json['variantId'],
    );
  }
}

class AttrValues {
  String attrId;
  String productAttrValueId;
  String attrValue;
  String attrName;

  AttrValues({
    required this.attrId,
    required this.productAttrValueId,
    required this.attrValue,
    required this.attrName,
  });

  factory AttrValues.fromJson(Map<String, dynamic> json) {
    return AttrValues(
      attrId: json['attrId'],
      productAttrValueId: json['productAttrValueId'],
      attrValue: json['attrValue'],
      attrName: json['attrName'],
    );
  }
}
