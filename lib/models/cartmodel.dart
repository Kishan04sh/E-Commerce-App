

class CartModel {
  List<CartDetail>? cartDetailList;
  String? message;
  String? status;

  CartModel({this.cartDetailList, this.message, this.status});

  CartModel.fromJson(Map<String, dynamic> json) {
    if (json['CartDetailList'] != null) {
      cartDetailList = <CartDetail>[];
      json['CartDetailList'].forEach((v) {
        cartDetailList!.add(CartDetail.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (cartDetailList != null) {
      data['CartDetailList'] = cartDetailList!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class CartDetail {
  int? productQuantity;
  String? cartId;
  String? productTotalPrice;
  String? productFrom;
  String? variantId;
  String? userId;
  ProductVariantList? productVariantList;
  String? addedOn;
  String? productName;

  CartDetail({
    this.productQuantity,
    this.cartId,
    this.productTotalPrice,
    this.productFrom,
    this.variantId,
    this.userId,
    this.productVariantList,
    this.addedOn,
    this.productName,
  });

  CartDetail.fromJson(Map<String, dynamic> json) {
    productQuantity = json['productQuantity'];
    cartId = json['cartId'];
    productTotalPrice = json['productTotalPrice'];
    productFrom = json['productFrom'];
    variantId = json['variantId'];
    userId = json['userId'];
    productVariantList = json['productVariantList'] != null
        ? ProductVariantList.fromJson(json['productVariantList'])
        : null;
    addedOn = json['addedOn'];
    productName = json['productName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productQuantity'] = productQuantity;
    data['cartId'] = cartId;
    data['productTotalPrice'] = productTotalPrice;
    data['productFrom'] = productFrom;
    data['variantId'] = variantId;
    data['userId'] = userId;
    if (productVariantList != null) {
      data['productVariantList'] = productVariantList!.toJson();
    }
    data['addedOn'] = addedOn;
    data['productName'] = productName;
    return data;
  }
}

class ProductVariantList {
  List<VariantImg>? variantImgList;
  String? price;
  List<ProductAttrList>? productAttrList;
  String? variantId;

  ProductVariantList({
    this.variantImgList,
    this.price,
    this.productAttrList,
    this.variantId,
  });

  ProductVariantList.fromJson(Map<String, dynamic> json) {
    if (json['varientImgList'] != null) {
      variantImgList = <VariantImg>[];
      json['varientImgList'].forEach((v) {
        variantImgList!.add(VariantImg.fromJson(v));
      });
    }
    price = json['price'];
    if (json['ProductAttrList'] != null) {
      productAttrList = <ProductAttrList>[];
      json['ProductAttrList'].forEach((v) {
        productAttrList!.add(ProductAttrList.fromJson(v));
      });
    }
    variantId = json['variantId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (variantImgList != null) {
      data['varientImgList'] = variantImgList!.map((v) => v.toJson()).toList();
    }
    data['price'] = price;
    if (productAttrList != null) {
      data['ProductAttrList'] = productAttrList!.map((v) => v.toJson()).toList();
    }
    data['variantId'] = variantId;
    return data;
  }
}

class VariantImg {
  String? variantImgId;
  String? variantImgURL;

  VariantImg({this.variantImgId, this.variantImgURL});

  VariantImg.fromJson(Map<String, dynamic> json) {
    variantImgId = json['variantImgId'];
    variantImgURL = json['variantImgURL'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['variantImgId'] = variantImgId;
    data['variantImgURL'] = variantImgURL;
    return data;
  }
}

class ProductAttrList {
  String? productVariantAttrValueId;
  String? productAttrValueId;
  Attributes? attributes;
  String? variantId;

  ProductAttrList({
    this.productVariantAttrValueId,
    this.productAttrValueId,
    this.attributes,
    this.variantId,
  });

  ProductAttrList.fromJson(Map<String, dynamic> json) {
    productVariantAttrValueId = json['product_variant_attr_value_id'];
    productAttrValueId = json['productAttrValueId'];
    attributes = json['Attributes'] != null
        ? Attributes.fromJson(json['Attributes'])
        : null;
    variantId = json['variantId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_variant_attr_value_id'] = productVariantAttrValueId;
    data['productAttrValueId'] = productAttrValueId;
    if (attributes != null) {
      data['Attributes'] = attributes!.toJson();
    }
    data['variantId'] = variantId;
    return data;
  }
}

class Attributes {
  String? attrId;
  String? productAttrValueId;
  String? attrKey;
  String? attrValue;

  Attributes({
    this.attrId,
    this.productAttrValueId,
    this.attrKey,
    this.attrValue,
  });

  Attributes.fromJson(Map<String, dynamic> json) {
    attrId = json['attrId'];
    productAttrValueId = json['productAttrValueId'];
    attrKey = json['attrKey'];
    attrValue = json['attrValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['attrId'] = attrId;
    data['productAttrValueId'] = productAttrValueId;
    data['attrKey'] = attrKey;
    data['attrValue'] = attrValue;
    return data;
  }
}
