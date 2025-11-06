import 'package:dots_indicator/dots_indicator.dart';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/models/cartmodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:readmore/readmore.dart';
import '../../constant/constant.dart';
import '../../widgets/photoView.dart';
import 'package:html/parser.dart' as html_parser;

class CartProductDetails extends StatefulWidget {
  final CartDetail? cart;
  const CartProductDetails({super.key, this.cart});

  @override
  State<CartProductDetails> createState() => _CartProductDetailsState();
}

class _CartProductDetailsState extends State<CartProductDetails> {
  int currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    final document = html_parser.parse(
        "Widget Async Red River Ocean Tree Flutter Yellow."
            " Dart Future Widget Blue Beautiful Provider Bloc River Sky."
            " Sky Flutter Yellow Sand BuildContext Red Ocean Beautiful."
            " Stream Widget River Sky Flutter Async Mountain Red."
            " Provider Dart Tree Future Yellow River Beautiful BuildContext Ocean."
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'
            ' Nulla nec velit rutrum, ultricies est eget, tempor nisl.'
            ' Morbi id leo ac est pretium placerat.'
            ' Sed nec ligula nec enim accumsan ultricies eget vitae risus.'
    );
    final String parsedText = document.body?.text ?? '';
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('${widget.cart?.productName}', style: AppFonts.textTheme.titleLarge),
        iconTheme: IconThemeData(color: Colors.white, size: 22),
      ),
      body: SingleChildScrollView(
        child: Column(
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
                        itemCount: widget.cart?.productVariantList?.variantImgList?.length ?? 0,
                        onPageChanged: (index) {
                          setState(() {
                            currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          final imageUrl = '${Constants().apiUrl}${widget.cart?.productVariantList?.variantImgList?[index].variantImgURL ?? ''}';
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ZoomableImagePage(
                                    imageUrls: widget.cart?.productVariantList?.variantImgList?.map((img) => '${Constants().apiUrl}${img.variantImgURL}').toList() ?? [],
                                    initialIndex: index,
                                  ),
                                ),
                              );
                            },
                            child: Image.network(
                              imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(child: Text('Error loading image'));
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  if ((widget.cart?.productVariantList?.variantImgList?.isNotEmpty ?? false))
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 10,
                      child: DotsIndicator(
                        dotsCount: widget.cart?.productVariantList?.variantImgList?.length ?? 0,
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
                          widget.cart!.productName ?? 'unknown',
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
                            '₹${widget.cart?.productVariantList?.price ?? ''}/-',
                            style: GoogleFonts.labrada(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
        
                          SizedBox(width: 5),
        
                          Text(
                            '₹${widget.cart?.productVariantList?.price ?? ''}/-',
                            style: GoogleFonts.labrada(
                              color: Colors.black54,
                              fontSize: 12,
                              decoration:
                              TextDecoration.lineThrough,
                            ),
                          ),
        
                          SizedBox(width: 8),
        
                          /*Text(
                            '${widget.cart.productVariantList.}% off',
                            style: GoogleFonts.labrada(
                              color: AppColors.blue,
                              fontSize: 15,
                            ),
                          ),*/
        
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
                    ...? widget.cart?.productVariantList?.productAttrList?.map((variant) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                                '${variant.attributes?.attrKey} : ${variant.attributes?.attrValue}',
                                style:AppFonts.textTheme.labelSmall
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    if ((widget.cart?.productVariantList?.productAttrList?.isEmpty ?? false))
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
    );
  }
}
