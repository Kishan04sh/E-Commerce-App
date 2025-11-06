import 'package:dots_indicator/dots_indicator.dart';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/wishlistmodel.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import '../../Colors/app_colors.dart';
import '../../CustomUi/CustomButton.dart';
import '../../models/product.dart';
import '../../utils/card_provider.dart';
import '../../widgets/photoView.dart';

class WishListProDetails extends StatefulWidget {
  final WishlistItem product;

  const WishListProDetails({Key? key, required this.product}) : super(key: key);

  @override
  State<WishListProDetails> createState() => _WishListProDetailsState();
}

class _WishListProDetailsState extends State<WishListProDetails> {
  Future<WatchlistProduct>? variantProduct;
  int currentIndex = 0;
  PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    variantProduct = Api().getProductByVariantId(variantId: widget.product.variantId);
  }


  Future<void> addToCartAndHandleError(String userId, String variantId, String variantPrice) async {
    try {
      final response = await Api().addToCart(
        userId: userId,
        variantId: variantId,
        productPrice: variantPrice,
        productfrom: 'Normal'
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(
          'Wishlist Product',
          style: AppFonts.textTheme.titleLarge,),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg,size: 22),
      ),
      body: FutureBuilder<WatchlistProduct>(
        future: variantProduct,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final pro = snapshot.data!.productDataList;
            final document = html_parser.parse(pro.productDescription);
            final String parsedText = document.body?.text ?? '';

            return Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 250,
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: Colors.white, width: 2),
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
                                  itemCount: pro.productVariantList[0].varientImgList.length,
                                  onPageChanged: (index) {
                                    setState(() {
                                      currentIndex = index;
                                    });
                                  },
                                  itemBuilder: (context, index) {
                                    return GestureDetector(
                                      onTap: (){
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ZoomableImagePage(
                                              imageUrls: pro.productVariantList[0].varientImgList.map((img) => '${Constants().apiUrl}${img.variantImgUrl}').toList(),
                                              initialIndex: index,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Image.network(
                                        '${Constants().apiUrl}${pro.productVariantList[0].varientImgList[0].variantImgUrl}',
                                        fit: BoxFit.contain,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Center(
                                              child:
                                                  Text('Error loading image'));
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            if (pro.productVariantList[0].varientImgList[0]
                                .variantImgUrl.isNotEmpty)
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 10,
                                child: DotsIndicator(
                                  dotsCount: pro.productVariantList[0]
                                      .varientImgList.length,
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

                      SizedBox(height: 8),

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
                                padding: EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 1),
                                child: Text(
                                  pro.productName,
                                  style: AppFonts.textTheme.titleMedium
                                ),
                              ),
                              SizedBox(height: 8),

                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 1),
                                child: Row(
                                  children: [
                                    Text(
                                      '₹${pro.productVariantList[0].productPrice}/-',
                                      style: GoogleFonts.labrada(
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),

                                    SizedBox(width: 5),

                                    Text(
                                      '₹${pro.productVariantList[0].productPrice}/-',
                                      style: GoogleFonts.labrada(
                                        color: Colors.black54,
                                        fontSize: 12,
                                        decoration:
                                            TextDecoration.lineThrough,
                                      ),
                                    ),

                                    SizedBox(width: 8),

                                    Text(
                                      '${pro.productDiscount}% off',
                                      style: GoogleFonts.labrada(
                                        color: AppColors.blue,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 4),

                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 1),
                                child: Text(
                                  'Free Delivery',
                                  style: AppFonts.textTheme.bodySmall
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


                              SizedBox(height: 4),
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
                                '${pro.couponCode}',
                                style: GoogleFonts.labrada(
                                    fontSize: 14,
                                    color: AppColors.blue,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),

                          ],
                        ),
                      ),

                      SizedBox(height: 8),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Product Details:',
                                  style: AppFonts.textTheme.titleMedium
                                ),
                              ),
                              ...pro.productVariantList[0].productAttrList
                                  .map((variant) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${variant.attributes.attrKey} : ${variant.attributes.attrValue}',
                                        style:AppFonts.textTheme.labelSmall
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                              if (pro.productVariantList[0].productAttrList
                                  .isEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text('No attributes available'),
                                ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 8),

                      // Product Description
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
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
                          ),
                        ),
                      ),

                      SizedBox(height: 8,),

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


                              Column(
                                children: [
                                  Icon(Icons.money, color: AppColors.myThemeColor, size: 20.0),
                                  Text('Cash on Delivery',style: AppFonts.textTheme.labelSmall,),
                                ],
                              ),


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

                      SizedBox(height: 60),


                    ],
                  ),
                ),

                 SizedBox(height: 20,),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: CustomButton(
                      text: 'Add to Cart',
                      onPressed: () async {
                       final userId = widget.product.userId;
                        final variantId = widget.product.variantId;
                        final price = widget.product.productVariant.price;
                        String variantPrice = price;
                        addToCartAndHandleError(userId, variantId, variantPrice);
                      },
                    ),
                  ),
                ),


              ],
            );
          } else {
            return Center(child: Text('Product not found'));
          }
        },
      ),
    );
  }
}
