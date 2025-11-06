import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/screens/product_Details_Page/wishlistProduct_Details.dart';
import 'package:ecommerce/utils/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../Colors/app_colors.dart';
import '../../constant/constant.dart';
import '../../models/wishlistmodel.dart';
import '../../utils/api.dart';

class WishlistItemCard extends StatelessWidget {
  final WishlistItem item;
  final Function(String wishlistId) onDelete;

  const WishlistItemCard({Key? key, required this.item, required this.onDelete})
      : super(key: key);

  void _removeItem(BuildContext context) async {
    try {
      final response = await Api().removeWishlistItem(item.wishlistId);
      if (response['status'] == 'success') {
        _showSnackBar(context, response['message']);
        Provider.of<WishlistProvider>(context, listen: false).removeFromWishlist(item.variantId);
        onDelete(item.wishlistId);
      } else {
        _showSnackBar(context, response['message']);
      }
    } catch (e) {
      _showSnackBar(context, 'Error removing item from wishlist: $e');
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.labrada(
            fontSize: 13,
            color: AppColors.lightWhiteBg,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: AppColors.myThemeColor,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => WishListProDetails(product: item)));
      },
      child: Container(
        margin: EdgeInsets.all(1),
        width: 160,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(2),
          boxShadow: [
            BoxShadow(
              color: Colors.grey[200]!,
                blurRadius: 1,
              spreadRadius: 0.9,
              offset: Offset(0,1)
            )
          ]
        ),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: item.productVariant.varientImgList.isNotEmpty
                        ? Image.network(
                            "${Constants().apiUrl}${item.productVariant.varientImgList[0].variantImgURL}",
                            width: double.infinity,
                            height: 100,
                            errorBuilder: (context, error, stackTrace) {
                              return SizedBox(
                                height: 100,
                                width: double.infinity,
                                child: Icon(
                                  Icons.image,
                                  size: 30,
                                  color: AppColors.lightWhiteBg,
                                ),
                              );
                            },
                            // fit: BoxFit.cover,
                          )
                        : SizedBox(
                            height: 100,
                            width: double.infinity,
                            child: Icon(
                              Icons.image,
                              size: 30,
                              color: AppColors.lightWhiteBg,
                            ),
                          ),
                  ),


                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey.shade100,
                      ),
                      child: Center(
                        child: IconButton(
                          onPressed: () => _removeItem(context),
                          icon: Icon(Icons.favorite, size: 20),
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8),

              Text(
                item.productVariant.productAttrList[0].attributes.attrValue,
                style: AppFonts.textTheme.labelSmall
              ),

              SizedBox(height: 4),

              Row(
                children: [
                  Text(
                    '₹${item.productVariant.price}/-',
                    style: AppFonts.textTheme.titleSmall
                  ),
                  SizedBox(width: 4),

                  Text(
                    '₹${item.productVariant.price}/-',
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

              SizedBox(height: 4),

              Text(
                '₹${(item.productVariant.price)} with 1 Special Offer',
                style: GoogleFonts.labrada(
                  color: AppColors.blue,
                  fontSize: 10,
                ),
              ),

              SizedBox(height: 4),

              Text(
                'Free Delivery',
                style: GoogleFonts.labrada(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),

              SizedBox(height: 8),

              Row(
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

            ],
          ),
        ),
      ),
    );
  }
}
