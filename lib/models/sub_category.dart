/*
class SubCategory {
  final String subCategoryImgName;
  final String subCategoryId;
  final String categoryName;
  final String categoryId;
  final String subCategoryName;
  final String subCategoryImgUrl;
  final List<Attribute> attrs;

  SubCategory({
    required this.subCategoryImgName,
    required this.subCategoryId,
    required this.categoryName,
    required this.categoryId,
    required this.subCategoryName,
    required this.subCategoryImgUrl,
    required this.attrs,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    List<dynamic> attrsJson = json['attrs'];
    List<Attribute> attrsList = attrsJson.map((attr) => Attribute.fromJson(attr)).toList();

    return SubCategory(
      subCategoryImgName: json['subCategoryImgName'],
      subCategoryId: json['subCategoryId'],
      categoryName: json['categoryName'],
      categoryId: json['categoryId'],
      subCategoryName: json['subCategoryName'],
      subCategoryImgUrl: json['subCategoryImgUrl'],
      attrs: attrsList,
    );
  }
}

class Attribute {
  final String attrId;
  final List<AttributeValue> attrValues;
  final String attrName;

  Attribute({
    required this.attrId,
    required this.attrValues,
    required this.attrName,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) {
    List<dynamic> attrValuesJson = json['attrValues'];
    List<AttributeValue> attrValuesList =
        attrValuesJson.map((attrVal) => AttributeValue.fromJson(attrVal)).toList();

    return Attribute(
      attrId: json['attrId'],
      attrValues: attrValuesList,
      attrName: json['attrName'],
    );
  }
}

class AttributeValue {
  final String attrValId;
  final String valName;

  AttributeValue({
    required this.attrValId,
    required this.valName,
  });

  factory AttributeValue.fromJson(Map<String, dynamic> json) {
    return AttributeValue(
      attrValId: json['attrValId'],
      valName: json['valName'],
    );
  }
}
*/

class SubCategory {
  final String subCategoryId;
  final String subCategoryName;
  final String subCategoryImgUrl;
  final List<Attribute> attrs;

  SubCategory({
    required this.subCategoryId,
    required this.subCategoryName,
    required this.subCategoryImgUrl,
    required this.attrs,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      subCategoryId: json['subCategoryId'],
      subCategoryName: json['subCategoryName'],
      subCategoryImgUrl: json['subCategoryImgUrl'],
      attrs: (json['attrs'] as List)
          .map((attrJson) => Attribute.fromJson(attrJson))
          .toList(),
    );
  }
}

class Attribute {
  final String attrId;
  final String attrName;
  final List<AttributeValue> attrValues;

  Attribute({
    required this.attrId,
    required this.attrName,
    required this.attrValues,
  });

  factory Attribute.fromJson(Map<String, dynamic> json) {
    return Attribute(
      attrId: json['attrId'],
      attrName: json['attrName'],
      attrValues: (json['attrValues'] as List)
          .map((valJson) => AttributeValue.fromJson(valJson))
          .toList(),
    );
  }
}

class AttributeValue {
  final String attrValId;
  final String valName;

  AttributeValue({
    required this.attrValId,
    required this.valName,
  });

  factory AttributeValue.fromJson(Map<String, dynamic> json) {
    return AttributeValue(
      attrValId: json['attrValId'],
      valName: json['valName'],
    );
  }
}
