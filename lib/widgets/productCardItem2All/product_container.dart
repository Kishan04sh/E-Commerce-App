import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constant/constant.dart';

class ProductContainer extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String price;

  ProductContainer({
    required this.title,
    required this.imageUrl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5.0),
      width: 170,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.network(
                '${Constants().apiUrl}$imageUrl',
                height: 100,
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


          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.labrada(
                fontWeight: FontWeight.w500,
                fontSize: 11,
              ),
            ),
          ),

          SizedBox(height: 4),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 0),
            child: Row(
              children: [
                Text(
                  '₹${price}/-',
                  style: AppFonts.textTheme.titleSmall,

                ),

                SizedBox(width: 4),

                Text(
                  '₹${price}/-',
                  style: GoogleFonts.labrada(
                    color: Colors.black54,
                    fontSize: 9,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),

                SizedBox(width: 4),

                Text(
                  '10% off',
                  style: AppFonts.textTheme.labelSmall
                ),
              ],
            ),
          ),

          SizedBox(height: 4),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            child: Text(
              '₹${price}/- with 1 Special Offer',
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
              style: AppFonts.textTheme.bodySmall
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
    );
  }
}
