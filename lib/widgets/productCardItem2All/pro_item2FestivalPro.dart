import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/festival_modal.dart';
import '../../screens/product_Details_Page/festivalProductDetails.dart';


class FestivalProduct2item extends StatelessWidget {
  final FestivalList product;
  final Constants constants;

  const FestivalProduct2item({
    Key? key,
    required this.product,
    required this.constants,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if the productVariantList is not empty and has at least one element
    final hasVariant = product.productVariantList.isNotEmpty;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Festivalproductdetails(product: product),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        width: 160,
        height: 230,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.white, width: 1),
          borderRadius: BorderRadius.circular(3),
          boxShadow: [
            BoxShadow(
              color: Colors.grey[600]!.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: Image.network(
                '${constants.apiUrl}${product.productImageUrl}',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    height: 90,
                    child: Icon(
                      Icons.image,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Text(
                product.productName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.textTheme.labelSmall,
              ),
            ),
            SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 0),
              child: Row(
                children: [
                  // Show price or default to 100
                  Text(
                    '₹${hasVariant ? product.productVariantList[0].productPrice : 100}/-',
                    style: GoogleFonts.labrada(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 4),
                  // Show original price with strikethrough or default to 100
                  Text(
                    '₹${hasVariant ? product.productVariantList[0].productPrice : 100}/-',
                    style: GoogleFonts.labrada(
                      color: Colors.black54,
                      fontSize: 9,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  SizedBox(width: 4),
                  // Show discount percentage or default to 10%
                  Text(
                    '${product.productDiscount.isNotEmpty ? product.productDiscount : 10}% off',
                    style: GoogleFonts.labrada(
                      color: AppColors.myThemeColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text(
                '₹${hasVariant ? product.productVariantList[0].productPrice : 100}/- with 1 Special Offer',
                style: GoogleFonts.labrada(
                  color: AppColors.blue,
                  fontSize: 10,
                ),
              ),
            ),
            SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text('Free Delivery', style: AppFonts.textTheme.bodySmall),
            ),
            SizedBox(height: 8),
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
                        Text('3.9', style: AppFonts.textTheme.bodyMedium),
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
          ],
        ),
      ),
    );
  }
}
