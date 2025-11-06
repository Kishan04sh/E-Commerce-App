import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/TopDealModal.dart';
import 'package:ecommerce/utils/card_provider.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import '../../CustomUi/CustomButton.dart';
import '../../utils/SharedPreferencesManager.dart';
import '../../utils/api.dart';
import '../../widgets/photoView.dart';

class TopDealProductDetails extends StatefulWidget {
  final TopDealData product;
  final Constants constant;

  const TopDealProductDetails({
    Key? key,
    required this.product,
    required this.constant,
  }) : super(key: key);

  @override
  State<TopDealProductDetails> createState() => _TopDealProductDetailsState();
}

class _TopDealProductDetailsState extends State<TopDealProductDetails> {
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

  Future<void> addToCartAndHandleError(String userId,
      double productPrice) async {
    final firstVariant = widget.product.topDealVariantList.first;
    try {
      final response = await Api().addToCart(
        userId: userId,
        variantId: firstVariant.variantId.toString(),
        productPrice: productPrice.toString(),
        productfrom: 'Normal'
      );
      _showSnackBar('${response['message']}');
      Provider.of<CartProvider>(context, listen:false).updateCart();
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

    if (widget.product.imgList == null || widget.product.imgList.isEmpty) {
      // Handle empty or null image list
      return Scaffold(
        appBar: AppBar(
          title: Text('TopDeal Product Detail',style: AppFonts.textTheme.titleLarge,),
        ),
        body: Center(child: Text('No images available')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(
          'TopProduct Detail',
          style: AppFonts.textTheme.titleLarge,
        ),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Carousel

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
                            itemCount: widget.product.imgList.length,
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
                                        imageUrls: widget.product.imgList.map((url) => '${widget.constant.apiUrl}${widget.product.imgList[index].variantImg}').toList(),
                                        initialIndex: index, // Pass the current index
                                      ),
                                    ),
                                  );
                                },
                                child: Image.network(
                                  '${widget.constant.apiUrl}${widget.product.imgList[index].variantImg}',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return SizedBox(
                                      height: 200,
                                      child: Icon(Icons.image,
                                        color: Colors.white,
                                        size: 50,
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 10,
                        child: DotsIndicator(
                          dotsCount: widget.product.imgList.length,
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
                        SizedBox(height: 16),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          child: Text(
                            widget.product.productName,
                            style: AppFonts.textTheme.titleMedium
                          ),
                        ),

                        SizedBox(height: 8),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          child: Row(
                            children: [
                              Text(
                                '₹${widget.product.actualPrice.toStringAsFixed(2)}/-',
                                style: GoogleFonts.labrada(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),

                              SizedBox(width: 5),

                              Text(
                                '₹${widget.product.productPrice}/-',
                                style: GoogleFonts.labrada(
                                  color: Colors.black54,
                                  fontSize: 12,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),

                              SizedBox(width: 8),

                              Text(
                                '${widget.product.productDiscount}% off',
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
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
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


                      ],
                    ),
                  ),
                ),



                SizedBox(height: 8),

                // Display all attributes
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
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Product Details:',
                            style: AppFonts.textTheme.titleMedium,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: widget.product.topDealVariantList.isNotEmpty
                              ? widget.product.topDealVariantList.map((
                              variant) {
                            return variant.attrValue != null
                                ? Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '${variant.attrKey} : ${variant.attrValue}',
                                    style: AppFonts.textTheme.labelSmall
                                  ),
                                ],
                              ),
                            )
                                : SizedBox
                                .shrink(); // Return an empty widget if no key-value pair
                          }).toList()
                              : [Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('No attributes available'),
                          )
                          ],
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
                            Icon(Icons.thumb_up, color: AppColors.blue, size: 20.0),
                            Text('Lowest Price',style: AppFonts.textTheme.labelSmall,),
                          ],
                        ),

                        Divider(color: Colors.black87,),

                        Column(
                          children: [
                            Icon(Icons.money, color: AppColors.blue, size: 20.0),
                            Text('Cash on Delivery',style: AppFonts.textTheme.labelSmall,),
                          ],
                        ),

                        Divider(color: Colors.black87, ),

                        Column(
                          children: [
                            Icon(Icons.refresh, color: AppColors.blue, size: 20.0),
                            Text('7-day Returns',style: AppFonts.textTheme.labelSmall,),
                          ],
                        ),

                      ],
                    ),
                  ),
                ),


              ],
            ),
          ),



          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: CustomButton(
                text: 'Add to Cart',
                onPressed: () async {
                  String? userId = await prefsManager.getUserId();
                  if (userId != null) {
                    await addToCartAndHandleError(
                        userId, widget.product.actualPrice);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('User not logged in.'),
                      ),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}