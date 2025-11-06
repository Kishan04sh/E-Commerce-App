
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/festival_modal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import '../../CustomUi/CustomButton.dart';
import '../../utils/SharedPreferencesManager.dart';
import '../../utils/api.dart';
import '../../utils/card_provider.dart';
import '../../widgets/photoView.dart';

class Festivalproductdetails extends StatefulWidget {
  final FestivalList product;
  const Festivalproductdetails({super.key, required this.product});

  @override
  State<Festivalproductdetails> createState() => _FestivalproductdetailsState();
}
class _FestivalproductdetailsState extends State<Festivalproductdetails> {
  PageController _pageController = PageController();
  int currentIndex = 0;
  late SharedPreferencesManager prefsManager;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
  }

  Future<void> addToCartAndHandleError(String userId, String variantId, String variantPrice) async {
    try {
      final response = await Api().addToCart(
        userId: userId,
        variantId: variantId,
        productPrice: variantPrice,
        productfrom: 'Festival',
      );
      _showSnackBar(response['message']);
      Provider.of<CartProvider>(context, listen: false).updateCart();
    } catch (e) {
      _showSnackBar('Failed to add item to cart');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppFonts.textTheme.bodyMedium,
        ),
        backgroundColor: AppColors.myThemeColor,
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final document = html_parser.parse(widget.product.productDescription);
    final String parsedText = document.body?.text ?? '';

    final imageList = widget.product.productVariantList[0].varientImgList;
    final hasImages = imageList.isNotEmpty;
    final hasVariant = widget.product.productVariantList.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(
          'Festival Details',
          style: AppFonts.textTheme.titleLarge
        ),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg ,size:22 ),
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 250,
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 4,
                                offset: Offset(0, 2), // Shadow position
                              ),
                            ],
                          ),
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: hasImages ? imageList.length : 1, // Display one placeholder if no images
                            onPageChanged: (index) {
                              setState(() {
                                currentIndex = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              if (hasImages) {
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ZoomableImagePage(
                                          imageUrls: imageList.map((url) => '${Constants().apiUrl}${imageList[index].variantImgUrl}').toList(),
                                          initialIndex: index, // Pass the current index
                                        ),
                                      ),
                                    );
                                  },

                                  child: Image.network(
                                    '${Constants().apiUrl}${imageList[index].variantImgUrl}',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SizedBox(
                                        height: 200,
                                        child: Icon(
                                          Icons.image,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                      );
                                    },
                                  ),
                                );
                              } else {
                                // Placeholder for when no images are available
                                return Center(
                                  child: Icon(
                                    Icons.image,
                                    size: 40,
                                    color: Colors.grey,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ),

                      if (hasImages)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 10,
                          child: DotsIndicator(
                            dotsCount: hasImages ? imageList.length : 1,
                            position: currentIndex.toDouble(),
                            decorator: DotsDecorator(
                              size: Size.square(8),
                              activeSize: Size(12, 8),
                              activeColor: AppColors.myThemeColor,
                              activeShape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 2), // Shadow position
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Text(
                            widget.product.productName,
                            style: AppFonts.textTheme.titleMedium,
                            // overflow: TextOverflow.ellipsis,
                            // maxLines: 1,
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Row(
                            children: [
                              Text(
                                '₹${hasVariant? widget.product.productVariantList[0].productPrice : 100}/-',
                                style: GoogleFonts.labrada(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),

                              SizedBox(width: 5),

                              Text(
                                '₹${hasVariant? widget.product.productVariantList[0].productPrice : 100}/-',
                                style: GoogleFonts.labrada(
                                  color: Colors.black54,
                                  fontSize: 12,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),

                              SizedBox(width: 8),

                              Text(
                                '${widget.product.productDiscount.isNotEmpty == true ? widget.product.productDiscount : 10}%off',
                                style: TextStyle(
                                  color: AppColors.blue,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),

                        //SizedBox(height: 8),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          child: Text(
                            'Free Delivery',
                            style: AppFonts.textTheme.bodySmall
                          ),
                        ),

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
                ),

                SizedBox(height: 5),

                Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  child: Row(
                    children: [
                      Text(
                        'Coupon: ',
                        style: AppFonts.textTheme.titleSmall,
                      ),

                      Expanded(
                        child: Text(
                          '${widget.product.couponCode}',
                          style: GoogleFonts.labrada(
                              fontSize: 14,
                              color: AppColors.blue,
                              fontWeight: FontWeight.w500),
                        ),
                      ),

                    ],
                  ),
                ),

                SizedBox(height: 5),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Visibility(
                    visible: widget.product.productVariantList.isNotEmpty && widget.product.productVariantList[0].productAttrList.isNotEmpty,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 4,
                            offset: Offset(0, 2), // Shadow position
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            child: Text(
                              'Product Details:',
                              style: AppFonts.textTheme.titleMedium,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: widget.product.productVariantList[0].productAttrList.length,
                                  itemBuilder: (context, index) {
                                    final attribute = widget.product.productVariantList[0].productAttrList[index];
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                                      child: Row(
                                        children: [
                                          Text(
                                            '${attribute.attributes.attrKey}: ${attribute.attributes.attrValue}',
                                            style: AppFonts.textTheme.labelSmall,
                                          ),
                                          SizedBox(width: 20),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),


                SizedBox(height: 5),
//////////////////////////////////////////////////////////////////////////////////////////////////
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 2), // Shadow position
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Description :',style: AppFonts.textTheme.titleMedium,),

                          SizedBox(height: 10,),

                          ReadMoreText(
                            parsedText,
                            trimLines: 10,
                            trimMode: TrimMode.Line,
                            trimCollapsedText: 'Read more',
                            trimExpandedText: 'Read less',
                            style: AppFonts.textTheme.labelSmall,
                            moreStyle: GoogleFonts.labrada(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.blue
                            ),
                            lessStyle: GoogleFonts.labrada(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.red
                            ),
                          ),
                        ],
                      ),
                    )
                  ),
                ),

                SizedBox(height: 8),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 2), // Shadow position
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.thumb_up, color: AppColors.myThemeColor, size: 20.0),
                            Text('Lowest Price',style: AppFonts.textTheme.labelSmall,),
                          ],
                        ),

                        Divider(color: Colors.black87,),

                        Column(
                          children: [
                            Icon(Icons.money, color: AppColors.myThemeColor, size: 20.0),
                            Text('Cash on Delivery',style: AppFonts.textTheme.labelSmall,),
                          ],
                        ),

                        Divider(color: Colors.black87, ),

                        Column(
                          children: [
                            Icon(Icons.refresh, color: AppColors.myThemeColor, size: 20.0),
                            Text('7-day Returns',style: AppFonts.textTheme.labelSmall,),
                          ],
                        ),

                      ],
                    ),
                  ),
                ),

                SizedBox(height: 16),

              ],
            ),
          ),

          // Add to Cart Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: CustomButton(
                text: 'Add to Cart',
                onPressed: () async {
                  String? userId = await prefsManager.getUserId();
                  final variantId = widget.product.productVariantList[0].variantId.toString();
                  final price = widget.product.productVariantList[0].productPrice.toString();
                  String variantPrice = price;
                  addToCartAndHandleError(userId!, variantId, variantPrice);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

