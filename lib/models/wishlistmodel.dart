class WishlistModel {
  final List<WishlistItem> wishlistDataList;
  final String message;
  final String status;

  WishlistModel({
    required this.wishlistDataList,
    required this.message,
    required this.status,
  });

  factory WishlistModel.fromJson(Map<String, dynamic> json) {
    var wishlistDataList = <WishlistItem>[];
    if (json['WishlistDataList'] != null) {
      (json['WishlistDataList'] as List).forEach((item) {
        wishlistDataList.add(WishlistItem.fromJson(item as Map<String, dynamic>));
      });
    }
    return WishlistModel(
      wishlistDataList: wishlistDataList,
      message: json['message'] ?? '',
      status: json['status'] ?? '',
    );
  }
}

class WishlistItem {
  final String variantId;
  final String wishlistId;
  final String userId;
  final ProductVariant productVariant;
  final String addedOn;

  WishlistItem({
    required this.variantId,
    required this.wishlistId,
    required this.userId,
    required this.productVariant,
    required this.addedOn,
  });

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    return WishlistItem(
      variantId: json['variantId'] ?? '',
      wishlistId: json['wishlistId'] ?? '',
      userId: json['userId'] ?? '',
      productVariant: json['productVariantList'] != null
          ? ProductVariant.fromJson(json['productVariantList'] as Map<String, dynamic>)
          : ProductVariant(varientImgList: [], quantity: '', price: '', productAttrList: [], variantId: ''),
      addedOn: json['addedOn'] ?? '',
    );
  }
}

class ProductVariant {
  final List<VariantImg> varientImgList;
  final String quantity;
  final String price;
  final List<ProductAttr> productAttrList;
  final String variantId;

  ProductVariant({
    required this.varientImgList,
    required this.quantity,
    required this.price,
    required this.productAttrList,
    required this.variantId,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> json) {
    var varientImgList = <VariantImg>[];
    if (json['varientImgList'] != null) {
      (json['varientImgList'] as List).forEach((item) {
        varientImgList.add(VariantImg.fromJson(item as Map<String, dynamic>));
      });
    }
    var productAttrList = <ProductAttr>[];
    if (json['ProductAttrList'] != null) {
      (json['ProductAttrList'] as List).forEach((item) {
        productAttrList.add(ProductAttr.fromJson(item as Map<String, dynamic>));
      });
    }
    return ProductVariant(
      varientImgList: varientImgList,
      quantity: json['productQuantity'] ?? '',
      price: json['productPrice'] ?? '',
      productAttrList: productAttrList,
      variantId: json['variantId'] ?? '',
    );
  }
}

class VariantImg {
  final String variantImgId;
  final String variantImgURL;

  VariantImg({
    required this.variantImgId,
    required this.variantImgURL,
  });

  factory VariantImg.fromJson(Map<String, dynamic> json) {
    return VariantImg(
      variantImgId: json['variantImgId'] ?? '',
      variantImgURL: json['variantImgURL'] ?? '',
    );
  }
}

class ProductAttr {
  final String productVariantAttrValueId;
  final String productAttrValueId;
  final Attributes attributes;
  final String variantId;

  ProductAttr({
    required this.productVariantAttrValueId,
    required this.productAttrValueId,
    required this.attributes,
    required this.variantId,
  });

  factory ProductAttr.fromJson(Map<String, dynamic> json) {
    return ProductAttr(
      productVariantAttrValueId: json['product_variant_attr_value_id'] ?? '',
      productAttrValueId: json['productAttrValueId'] ?? '',
      attributes: json['Attributes'] != null
          ? Attributes.fromJson(json['Attributes'] as Map<String, dynamic>)
          : Attributes(attrId: '', productAttrValueId: '', attrKey: '', attrValue: ''),
      variantId: json['variantId'] ?? '',
    );
  }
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

  factory Attributes.fromJson(Map<String, dynamic> json) {
    return Attributes(
      attrId: json['attrId'] ?? '',
      productAttrValueId: json['productAttrValueId'] ?? '',
      attrKey: json['attrKey'] ?? '',
      attrValue: json['attrValue'] ?? '',
    );
  }
}
