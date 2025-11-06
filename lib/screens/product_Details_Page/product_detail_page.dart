/*
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/CustomUi/CustomButton.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import '../utils/SharedPreferencesManager.dart';
import '../utils/api.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductData product;
  final Constants constants;

  const ProductDetailPage({
    Key? key,
    required this.product,
    required this.constants,
  }) : super(key: key);

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String selectedVariantImageURL = '';
  List<Map<String, String>> selectedVariantAttributes = [];
  List<String> variantImageURLs = [];
  int currentIndex = 0;
  PageController _pageController = PageController();
  int selectedVariantIndex = -1;
  String productVariantId = '';
  double selectedVariantPrice = 0.0;
  late SharedPreferencesManager prefsManager;
  bool isVariantSelected = false;

  @override
  void initState() {
    super.initState();
    // Initialize the image URL, price, and attributes with the main product data
    initializeSharedPreferences();
    selectedVariantImageURL = widget.product.productImageURL;
    selectedVariantPrice =
        double.parse(widget.product.productVariantList.first.price);
    if (widget.product.productVariantList.isNotEmpty &&
        widget.product.productVariantList.first.productAttrList.isNotEmpty) {
      selectedVariantAttributes =
          widget.product.productVariantList.first.productAttrList
              .map((attrList) => {
                    'Key': attrList.attributes.attrKey,
                    'Value': attrList.attributes.attrValue,
                  })
              .toList();
    }
    // Get the default variant images
    variantImageURLs = widget.product.productVariantList
        .map((variant) => variant.varientImgList.isNotEmpty
            ? variant.varientImgList.first.variantImgURL
            : '')
        .toList();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
    // Initialize prefsManager using getInstance method
  }

  Future<void> addToCartAndHandleError(String userId,String variantId, String variantPrice ) async {
    try {
      final response = await Api().addToCart(
        userId: userId,
        variantId: variantId,
        productPrice: variantPrice,
      );

      print("cart response ${response}");

      if (response['status']=="success") {
        // Show a snackbar with a success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${response['message']}'),
          ),
        );
      } else {
        // Handle other types of response (optional)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${response['message']}'),
          ),
        );
        print('${response['message']}');
      }
      // Item added to cart successfully
    } catch (e) {
      // Handle error
      print('Error adding item to cart: $e');
    }
  }



  Future<void> addToWishlistAndHandleResponse(String userId, String variantId) async {
    try {
      Map<String, dynamic> result = await Api().addToWishlist(userId, variantId);
      print(result);
      // Handle the result here as needed (e.g., update UI, show success message)
    } catch (e) {
      print('Error: $e');
      // Handle error (e.g., show error message)
    }
  }







  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Product Detail'),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
      ),
      body: Column(
        children: [
          
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 200,
                    child: Stack(
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          scrollDirection: Axis.horizontal,
                          itemCount: variantImageURLs.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Image.network(
                              '${widget.constants.apiUrl}${variantImageURLs[index]}',
                              width: 200,
                              height: 200,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Text('Error loading image');
                              },
                            );
                          },
                        ),
                        
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 10,
                          child: DotsIndicator(
                            dotsCount: variantImageURLs.length,
                            position: currentIndex.toDouble(),
                            decorator: DotsDecorator(
                              size: Size.square(8),
                              activeSize: Size(12, 8),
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

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Name: ${widget.product.productName}',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          overflow:TextOverflow.ellipsis,
                        ),
                      ),

                      IconButton(
                        icon: Icon(Icons.favorite_border),
                        onPressed:  ()async{
                          if(isVariantSelected){
                            String? userId = await prefsManager.getUserId();
                            addToWishlistAndHandleResponse(userId!, productVariantId);
                          }else{
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please select a variant first.'),
                              ),
                            );
                          }

                        },
                        color: Colors.red,
                        iconSize: 40,
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

                  Text(
                    '₹${selectedVariantPrice.toStringAsFixed(2)}/-',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black54),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Product Variants:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),

                  Container(
                    height: 70,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.product.productVariantList.length,
                      itemBuilder: (context, index) {
                        final variant = widget.product.productVariantList[index];
                        print(variant);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedVariantImageURL = variant
                                  .varientImgList.isNotEmpty
                                  ? variant.varientImgList.first.variantImgURL
                                  : widget.product.productImageURL;
                              selectedVariantPrice =
                                  double.parse(variant.price);
                              selectedVariantAttributes =
                                  variant.productAttrList
                                      .map((attrList) => {
                                    'Key': attrList.attributes.attrKey,
                                    'Value':
                                    attrList.attributes.attrValue,
                                  })
                                      .toList();
                              variantImageURLs = variant.varientImgList
                                  .map((img) => img.variantImgURL)
                                  .toList();
                              currentIndex = 0;
                              _pageController.jumpToPage(0);
                              selectedVariantIndex = index;
                              productVariantId = variant.variantId;
                              selectedVariantPrice = double.parse(variant.price);
                              isVariantSelected = true;
                            });
                          },

                          child: Container(
                            margin: EdgeInsets.only(right: 16),
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: selectedVariantIndex == index
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.network(
                                  variant.varientImgList.isNotEmpty
                                      ? '${widget.constants.apiUrl}${variant.varientImgList.first.variantImgURL}'
                                      : '',
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                ),
                                SizedBox(height: 8),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),



                  SizedBox(height: 8),
                  // Text(
                  //   'Description: ${widget.product.productDescription}',
                  //   style: TextStyle(fontSize: 16),
                  // ),

                  Html(
                    data: """
                        Description: ${widget.product.productDescription}
                     """
                  ),


                  SizedBox(height: 16),

                  Text(
                    'Selected Variant:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),

                  SizedBox(height: 8),

                  if (selectedVariantAttributes.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var attribute in selectedVariantAttributes)
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 4),
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${attribute['Key']}: ${attribute['Value']}',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                          ),
                      ],
                    ),

                  SizedBox(height: 8),


                ],
              ),
            ),
          ),

          SizedBox(height: 16),

          CustomButton(
              text: "Add to Cart",
              onPressed: () async{
                if(isVariantSelected){
                  String? userId = await prefsManager.getUserId();
                  addToCartAndHandleError(userId!, productVariantId, "${selectedVariantPrice}");
                }else{
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Please select a variant first.'),
                    ),
                  );
                }

              })
        ],
      ),
    );
  }
}
*//*


import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import '../Colors/app_colors.dart';
import '../CustomUi/CustomButton.dart';
import '../constant/constant.dart';
import '../models/product_model.dart';
import '../utils/SharedPreferencesManager.dart';
import '../utils/api.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductData product;
  final Constants constants;

  const ProductDetailPage({
    Key? key,
    required this.product,
    required this.constants,
  }) : super(key: key);

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String selectedVariantImageURL = '';
  List<Map<String, String>> selectedVariantAttributes = [];
  List<String> variantImageURLs = [];
  int currentIndex = 0;
  PageController _pageController = PageController();
  int selectedVariantIndex = -1;
  String productVariantId = '';
  double selectedVariantPrice = 0.0;
  late SharedPreferencesManager prefsManager;
  bool isVariantSelected = false;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
    initializeProductDetails();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();

  }

  Future<void> initializeProductDetails() async {
      final firstVariant = widget.product.productVariantList.first;
      setState(() {
        selectedVariantImageURL = firstVariant.varientImgList.isNotEmpty
            ? firstVariant.varientImgList.first.variantImgURL
            : widget.product.productImageURL;
        selectedVariantPrice = double.parse(firstVariant.price);
        selectedVariantAttributes = firstVariant.productAttrList
            .map((attrList) => {
          'Key': attrList.attributes.attrKey,
          'Value': attrList.attributes.attrValue,
        })
            .toList();
        variantImageURLs = firstVariant.varientImgList
            .map((img) => img.variantImgURL)
            .toList();
        productVariantId = firstVariant.variantId;
      });
    }



  Future<void> addToCartAndHandleError(String userId, String variantId, String variantPrice) async {
    try {
      final response = await Api().addToCart(
        userId: userId,
        variantId: variantId,
        productPrice: variantPrice,
      );

      if (response['status'] == "success") {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${response['message']}'),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${response['message']}'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to add item to cart'),
        ),
      );
    }
  }

  Future<void> addToWishlistAndHandleResponse(String userId, String variantId) async {
    try {
      Map<String, dynamic> result = await Api().addToWishlist(userId, variantId);
      if (result['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${result['message']}'),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${result['message']}'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to add item to wishlist'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Product Detail'),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Carousel
            SizedBox(
              height: 250,
              child: Stack(
                children: [

                  PageView.builder(
                    controller: _pageController,
                    itemCount: variantImageURLs.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Image.network(
                        '${widget.constants.apiUrl}${variantImageURLs[index]}',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(child: Text('Error loading image'));
                        },
                      );
                    },
                  ),

                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 10,
                    child: DotsIndicator(
                      dotsCount: variantImageURLs.length,
                      position: currentIndex.toDouble(),
                      decorator: DotsDecorator(
                        size: Size.square(8),
                        activeSize: Size(12, 8),
                        activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            // Product Name and Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Expanded(
                  child: Text(
                    widget.product.productName,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                IconButton(
                  icon: Icon(Icons.favorite_border),
                  onPressed: () async {
                    if (isVariantSelected) {
                      String? userId = await prefsManager.getUserId();
                      addToWishlistAndHandleResponse(userId!, productVariantId);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Please select a variant first.'),
                        ),
                      );
                    }
                  },
                  color: Colors.red,
                  iconSize: 30,
                ),
              ],
            ),

            SizedBox(height: 8),

            Text(
              '₹${selectedVariantPrice.toStringAsFixed(2)}/-',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black54),
            ),

            SizedBox(height: 16),

            // Product Variants
            Text(
              'Product Variants:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            Container(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.product.productVariantList.length,
                itemBuilder: (context, index) {
                  final variant = widget.product.productVariantList[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedVariantImageURL = variant.varientImgList.isNotEmpty
                            ? variant.varientImgList.first.variantImgURL
                            : widget.product.productImageURL;
                        selectedVariantPrice = double.parse(variant.price);
                        selectedVariantAttributes = variant.productAttrList
                            .map((attrList) => {
                          'Key': attrList.attributes.attrKey,
                          'Value': attrList.attributes.attrValue,
                        })
                            .toList();
                        variantImageURLs = variant.varientImgList
                            .map((img) => img.variantImgURL)
                            .toList();
                        currentIndex = 0;
                        _pageController.jumpToPage(0);
                        selectedVariantIndex = index;
                        productVariantId = variant.variantId;
                        isVariantSelected = true;
                      });
                    },

                    child: Container(
                      margin: EdgeInsets.only(right: 16),
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: selectedVariantIndex == index
                              ? Colors.red
                              : Colors.grey,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.network(
                            variant.varientImgList.isNotEmpty
                                ? '${widget.constants.apiUrl}${variant.varientImgList.first.variantImgURL}'
                                : '',
                            width: 60,
                            height: 50,
                            fit: BoxFit.cover,
                          ),

                          SizedBox(height: 8),

                          Text(
                            variant.productAttrList.isNotEmpty
                                ? variant.productAttrList.first.attributes.attrValue
                                : '',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 16),

            // Product Description
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey,width: 1)
              ),
              child: Html(
                data: """
                  <h2>Description</h2>
                  <p>${widget.product.productDescription}</p>
                """,
                style: {
                  "p": Style(
                    fontSize: FontSize.large,
                    color: Colors.black87,
                  ),
                  "h2": Style(
                    fontSize: FontSize.large,
                    fontWeight: FontWeight.bold,
                  ),
                },
              ),
            ),

            SizedBox(height: 16),

            // Selected Variant Attributes
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.grey,width: 1)
              ),
              child: Column(
                children: [

                  Text(
                    'Selected Variant:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),

                  SizedBox(height: 8),

                  if (selectedVariantAttributes.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: selectedVariantAttributes.map((attribute) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [

                              Text(
                                '${attribute['Key'] ?? ''} : ${attribute['Value'] ?? ''}',
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                              SizedBox(width: 20,),

                            ],
                          ),
                        );
                      }).toList(),
                    ),

                  SizedBox(height: 16),
                ],
              ),
            ),

            SizedBox(height: 16),



            // Add to Cart Button
            CustomButton(
              text: 'Add to Cart',
              onPressed: () async {
                if (isVariantSelected) {
                  String? userId = await prefsManager.getUserId();
                  addToCartAndHandleError(userId!, productVariantId, selectedVariantPrice.toString());
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Please select a variant first.'),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
*/


import 'package:dots_indicator/dots_indicator.dart';
import 'package:ecommerce/utils/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';
import '../../APPFont/appFont.dart';
import '../../Colors/app_colors.dart';
import '../../CustomUi/CustomButton.dart';
import '../../constant/constant.dart';
import '../../models/product_model.dart';
import '../../utils/SharedPreferencesManager.dart';
import '../../utils/api.dart';
import '../../utils/card_provider.dart';
import '../../widgets/photoView.dart';
import '../../widgets/productCardItem2All/product_item2.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductData product;
  final Constants constants;

  const ProductDetailPage({
    Key? key,
    required this.product,
    required this.constants,
  }) : super(key: key);

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String selectedVariantImageURL = '';
  List<Map<String, String>> selectedVariantAttributes = [];
  List<String> variantImageURLs = [];
  int currentIndex = 0;
  PageController _pageController = PageController();
  int selectedVariantIndex = 0; // Initialize to the first variant
  String productVariantId = '';
  double selectedVariantPrice = 0.0;
  late SharedPreferencesManager prefsManager;
  bool isVariantSelected = true; // Initialize to true as first variant is always selected
  bool isInWishlist = false;
  Future<ProductModel>? ProSubcatgory;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
    initializeProductDetails();
    ProSubcatgory = Api().fetchProductsBySubcategory(widget.product.subCategoryId);
    print('subcategory ${widget.product.subCategoryId}');
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
  }


  Future<void> initializeProductDetails() async {
    final firstVariant = widget.product.productVariantList.first;
    setState(() {
      selectedVariantImageURL = firstVariant.varientImgList.isNotEmpty
          ? firstVariant.varientImgList.first.variantImgUrl
          : widget.product.productImageURL;
      selectedVariantPrice = double.parse(firstVariant.productPrice);
      selectedVariantAttributes = firstVariant.productAttrList
          .map((attrList) => {
        'Key': attrList.attributes.attrKey,
        'Value': attrList.attributes.attrValue,
      })
          .toList();
      variantImageURLs = firstVariant.varientImgList
          .map((img) => img.variantImgUrl)
          .toList();
      productVariantId = firstVariant.variantId;
    });
  }


  ///////////////////////////////////////////////////////////////////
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

///////////////////////////////////////////////////////////
  Future<void> addToWishlistAndHandleResponse(String userId, String variantId, String productfrom) async {
    try {
      Map<String, dynamic> result = await Api().addToWishlist(userId, variantId, productfrom);
      setState(() {
        isInWishlist = result['status'] == 'success';
      });
      _showSnackBar('${result['message']}');
    } catch (e) {
      _showSnackBar('Failed to add item to wishlist');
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


//////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    final document = html_parser.parse(widget.product.productDescription);
    final String parsedText = document.body?.text ?? '';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Product Detail',style: AppFonts.textTheme.titleLarge,),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg,size: 22),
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
                            itemCount: variantImageURLs.length,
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
                                        imageUrls: variantImageURLs.map((url) => '${widget.constants.apiUrl}$url').toList(),
                                        initialIndex: index, // Pass the current index
                                      ),
                                    ),
                                  );
                                },
                                child: Image.network(
                                  '${widget.constants.apiUrl}${variantImageURLs[index]}',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return  SizedBox(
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

                      if (variantImageURLs.isNotEmpty)
                        Positioned(
                        left: 0,
                        right: 0,
                        bottom: 10,
                        child: DotsIndicator(
                          dotsCount: variantImageURLs.length,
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

//////////////////////////////////////////////////////////////////////////////////////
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
                        // Product Name and Price
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  widget.product.productName,
                                  style: AppFonts.textTheme.titleMedium,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),

                              Consumer<WishlistProvider>(
                                  builder: (context,WishlistProvider,child ) {
                                    bool isInWishlist = WishlistProvider.isInWishlist(widget.product.productVariantList[0].variantId);
                                    return IconButton(
                                      icon: Icon(
                                        isInWishlist ? Icons.favorite : Icons.favorite_border,
                                        color: isInWishlist ? Colors.red : Colors.grey,
                                      ),
                                      onPressed: () async {
                                        if (isVariantSelected) {
                                          String? userId = await prefsManager.getUserId();
                                          await addToWishlistAndHandleResponse(userId!, productVariantId,'Normal');
                                          WishlistProvider.addToWishlist(widget.product.productVariantList[0].variantId);
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Please select a variant first.'),
                                            ),
                                          );
                                        }
                                      },
                                      iconSize: 30,
                                    );
                              }),

                            ],
                          ),
                        ),


                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Row(
                            children: [
                              Text(
                                '₹${selectedVariantPrice.toStringAsFixed(2)}/-',
                                style: GoogleFonts.labrada(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),

                              SizedBox(width: 5),

                              Text(
                                '₹${selectedVariantPrice.toStringAsFixed(2)}/-',
                                style: GoogleFonts.labrada(
                                  color: Colors.black54,
                                  fontSize: 12,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),

                              SizedBox(width: 8),

                              Text(
                                '10% ${widget.product.productDiscount}%off',
                                style: GoogleFonts.labrada(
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
                            style: AppFonts.textTheme.bodySmall,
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

                        // Product Variants
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Text(
                            'Select Product Variants:',
                            style: AppFonts.textTheme.bodySmall,
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Container(
                            height: 100,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: widget.product.productVariantList.length,
                              itemBuilder: (context, index) {
                                final variant = widget.product.productVariantList[index];
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedVariantImageURL = variant.varientImgList.isNotEmpty
                                          ? variant.varientImgList.first.variantImgUrl
                                          : widget.product.productImageURL;
                                      selectedVariantPrice = double.parse(variant.productPrice);
                                      selectedVariantAttributes = variant.productAttrList
                                          .map((attrList) => {
                                        'Key': attrList.attributes.attrKey,
                                        'Value': attrList.attributes.attrValue,
                                      })
                                          .toList();
                                      variantImageURLs = variant.varientImgList
                                          .map((img) => img.variantImgUrl)
                                          .toList();
                                      currentIndex = 0;
                                      _pageController.jumpToPage(0);
                                      selectedVariantIndex = index;
                                      productVariantId = variant.variantId;
                                      isVariantSelected = true;
                                    });
                                  },

                                  child: Container(
                                    margin: EdgeInsets.only(right: 16),
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: selectedVariantIndex == index
                                            ? Colors.red : Colors.grey,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),

                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Image.network(
                                          variant.varientImgList.isNotEmpty
                                              ? '${widget.constants.apiUrl}${variant.varientImgList.first.variantImgUrl}'
                                              : '',
                                          width: 60,
                                          height: 50,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context,error, stackTrace){
                                            return Icon(
                                              Icons.image,
                                              size: 50,
                                              color: AppColors.lightWhiteBg,
                                            );
                                          },

                                        ),

                                        SizedBox(height: 8),

                                        Text(
                                          variant.productAttrList.isNotEmpty
                                              ? variant.productAttrList.first.attributes.attrValue
                                              : '',
                                          style: GoogleFonts.labrada(
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

////////////////////////////////////////////////////////////////////////////////////

                SizedBox(height: 8),

                // Selected Variant Attributes
                if (selectedVariantAttributes.isNotEmpty)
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
                            padding: const EdgeInsets.all(5.0),
                            child: Text(
                              'Product Details:',
                              style: AppFonts.textTheme.titleMedium,
                            ),
                          ),
                          SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: selectedVariantAttributes.map((attribute) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${attribute['Key'] ?? ''} : ${attribute['Value'] ?? ''}',
                                      style: AppFonts.textTheme.labelSmall,
                                    ),
                                    SizedBox(width: 20),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                ////////////////////////////////////////////////////////////////////////////
                SizedBox(height: 8),

                // Product Description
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

                ////////////////////////////////////////////////////////////////////////////////

                SizedBox(height: 10),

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

                SizedBox(height: 10),


                Container(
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
                  child: FutureBuilder<ProductModel>(
                    future: ProSubcatgory,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData || snapshot.data!.productDataList.isEmpty) {
                        return Center(child: Text('No products found'));
                      } else {
                        List<ProductData> products = snapshot.data!.productDataList;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 1,
                            mainAxisSpacing: 1,
                            childAspectRatio: 0.7,
                          ),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            return Container(
                              child: ProductItem2(
                                product: products[index],
                                constants: widget.constants,
                              ),
                            );
                          },
                        );
                      }
                    },
                  ),
                )


              ],
            ),
          ),

          // Add to Cart Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: CustomButton(
                text: 'Add to Cart',
                onPressed: () async {
                  if (isVariantSelected) {
                    String? userId = await prefsManager.getUserId();
                    addToCartAndHandleError(userId!, productVariantId, selectedVariantPrice.toString());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Please select a variant first.'),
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