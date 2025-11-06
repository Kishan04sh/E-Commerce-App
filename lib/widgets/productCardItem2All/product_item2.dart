import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/screens/product_Details_Page/product_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductItem2 extends StatelessWidget {
  final ProductData product;
  final Constants constants;

  const ProductItem2({
    Key? key,
    required this.product,
    required this.constants,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(product: product, constants: constants),
          ),
        );
      },
      
      child: Container(
        margin: EdgeInsets.all(3),
        width: 160,
        height: 230,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.white,width: 1),
          borderRadius: BorderRadius.circular(3),
          boxShadow: [
            BoxShadow(
              color: Colors.grey[600]!.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(0, 1),
            )
          ]
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              width: double.infinity,
              height: 90,
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                image: DecorationImage(
                  image: NetworkImage(
                      '${constants.apiUrl}${product.productImageURL}'),
                  fit: BoxFit.contain,
                ),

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
                  Text(
                    '₹${product.productVariantList[0].productPrice}/-',
                    style: AppFonts.textTheme.titleSmall,
                  ),

                  SizedBox(width: 4),

                  Text(
                    '₹${product.productVariantList[0].productPrice}/-',
                    style: GoogleFonts.labrada(
                      color: Colors.black54,
                      fontSize: 9,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),

                  SizedBox(width: 4),

                  Text(
                    '10% ${product.productDiscount} off',
                    style: AppFonts.textTheme.labelSmall,
                  ),
                ],
              ),
            ),

            SizedBox(height: 4),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text(
                '₹${product.productVariantList[0].productPrice}/- with 1 Special Offer',
                style: GoogleFonts.labrada(
                  color: AppColors.blue,
                  fontSize: 10,
                ),
              ),
            ),

            SizedBox(height: 4),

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

          ],
        ),
      ),
    );
  }
}