


import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/screens/product_Details_Page/product_TopDeal_detail.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../APPFont/appFont.dart';
import '../../constant/constant.dart';
import '../../models/TopDealModal.dart';


class ProductItemTopDeal extends StatelessWidget {
  final TopDealData product;
  const ProductItemTopDeal({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TopDealProductDetails(
              product: product,
              constant: Constants(),
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 3,vertical: 2),
        width: 175,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(3),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1.5,
              offset: Offset(0, 1),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              color: Colors.grey[100],
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                  child: Image.network(
                    '${Constants().apiUrl}${product.productImage}',
                    height: 110,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return SizedBox(
                        height: 100,
                        width: double.infinity,
                        child: Icon(
                          Icons.image,
                          size: 30,
                          color: Colors.grey[200],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Text(
                product.productName,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.textTheme.labelSmall,
              ),
            ),

            SizedBox(height: 4),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 0),
              child: Row(
                children: [
                  Text(
                    '₹${product.actualPrice.toStringAsFixed(2)}/-',
                    style: AppFonts.textTheme.titleSmall
                  ),

                  SizedBox(width: 4),

                  Text(
                    '₹${product.productPrice}/-',
                    style: GoogleFonts.labrada(
                      color: Colors.black54,
                      fontSize: 8,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),

                  SizedBox(width: 4),

                  Text(
                    '${product.productDiscount}% off',
                    style: GoogleFonts.labrada(
                      color: AppColors.myThemeColor,
                      fontSize: 10.5,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 4),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text(
                '₹${product.actualPrice.toStringAsFixed(2)}/- with 1 Special Offer',
                style: GoogleFonts.labrada(
                  color: AppColors.blue,
                  fontSize: 10,
                ),
              ),
            ),


            SizedBox(height: 3),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text(
                'Free Delivery',
                style: GoogleFonts.labrada(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 6),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Text(
                            '3.9',
                            style: AppFonts.textTheme.bodyMedium
                        ),
                        SizedBox(width: 2),

                        Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 12,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 4),

                  Text(
                    '(534)',
                    style: AppFonts.textTheme.labelSmall,
                  ),
                ],
              ),
            ),

            SizedBox(width: 6),

          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////
/*


ProductData convertToProductData(TopDealData topDeal) {
  return ProductData(
    productImageURL: topDeal.productImage,
    brandName: topDeal.brandName,
    productId: topDeal.topDealId,
    vendorId: topDeal.vendorId,
    subCategoryId: topDeal.subCategoryId,
    vendorName: topDeal.vendorName,
    categoryName: topDeal.categoryName,
    productName: topDeal.productName,
    subCategoryName: topDeal.subCategoryName,
    brandId: topDeal.brandId,

    productVariantList: topDeal.topDealVariantList.map((variant) {
      return ProductVariant(
        varientImgList: topDeal.imgList.map((img) {
          return VarientImgList(
            variantImgId: img.variantImgId,
            variantImgURL: img.variantImg,
          );
        }).toList(),
        quantity: '', // Adjust as needed, or set a default value
        price: topDeal.productPrice,
        productAttrList: [
          ProductAttrList(
            productVariantAttrValueId: '', // Adjust as needed, or set a default value
            productAttrValueId: '', // Adjust as needed, or set a default value
            attributes: Attributes(
              attrId: variant.attrId,
              productAttrValueId: '', // Adjust as needed, or set a default value
              attrKey: variant.attrKey,
              attrValue: variant.attrValue,
            ),
            variantId: variant.variantId,
          ),
        ],
        variantId: variant.variantId,
      );
    }).toList(),
    categoryId: topDeal.categoryId,
    productDescription: topDeal.productDescription,
  );
}

*/

