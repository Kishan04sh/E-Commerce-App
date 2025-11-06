
import 'dart:core';
import 'dart:math';
//import 'package:camera/camera.dart';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/models/product_model.dart';
//import 'package:ecommerce/screens/Camera/camera_screen.dart';
import 'package:ecommerce/screens/MainPage/searchScreen.dart';
import 'package:ecommerce/screens/auction_screen.dart';
import 'package:ecommerce/screens/festival_screen.dart';
import 'package:ecommerce/screens/viewall_productscreen.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:ecommerce/widgets/Auction_pages/auction_container.dart';
import 'package:ecommerce/widgets/carousel_banner.dart';
import 'package:ecommerce/widgets/productCardItem2All/festivalproshowlist.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constant/constant.dart';
import '../../models/festival_modal.dart';
import '../../widgets/Servies/MainServiceCon.dart';
import '../../widgets/categoryScreen/category_widget.dart';
import '../../widgets/productCardItem2All/all_products_container.dart';
import '../../widgets/productCardItem2All/product_container.dart';
import '../../widgets/productCardItem2All/topDealPro.dart';
import '../product_Details_Page/product_detail_page.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _speechEnabled = false;
  String _wordsSpoken = "";
  //late List<CameraDescription> _cameras;
  //late CameraController _cameraController;
 // bool _isCameraInitialized = false;
  bool _isListening = false;
  Future<ProductModel>? _allProductsFuture; // fetch all product
  List<ProductData>? _randomProducts;
  Future<FestivalModal>? _festivalFuture;



  @override
  void initState() {
    super.initState();
    //_initializeCamera();
    _allProductsFuture = Api().getAllProducts();
    _festivalFuture = Api().fetchFestival();
    initSpeech();
  }


  void initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }

  void _startListening() async {
    await _speechToText.listen(onResult: (result) {
      setState(() {
        _wordsSpoken = result.recognizedWords;
        _searchController.text = _wordsSpoken;
        _isListening = _speechToText.isListening;
      });
    });
    setState(() {
      _isListening = true;
    });
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {
      _isListening = false;
    });
  }

  /*Future<void> _initializeCamera() async {
    try {
      WidgetsFlutterBinding.ensureInitialized();
      _cameras = await availableCameras();
      _cameraController = CameraController(
        _cameras[0],
        ResolutionPreset.medium,
      );
      await _cameraController.initialize();
      setState(() {
        _isCameraInitialized = true;
      });
    } catch (e) {
      print('Error initializing camera: $e');
    }
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }
*/

  @override
  Widget build(BuildContext context) {
    ///////////////////////////////////////////// main page calling feature
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.lightred,
                AppColors.lightWhiteBg,
              ],
            )
          ),

          child: FutureBuilder<ProductModel>(
            future: _allProductsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              if (!snapshot.hasData || snapshot.data!.productDataList.isEmpty) {
                return Center(child: Text('No products available.'));
              }
              List<ProductData> products = snapshot.data!.productDataList;
              if (_randomProducts == null) {
                _randomProducts = _getRandomProducts(products, 25);
              }

              return SingleChildScrollView(
                child: Column(
                  children: [

                    _buildSearchBar(),

                    CarouselBanner(),

                    SizedBox(height: 8,),

                    _buildCategoryRow(),

                    Mainservicecon(),

                    _buildImageBan(
                        image: 'https://img.freepik.com/premium-photo/photocomposition-horizontal-online-shopping-banner_23-2151201779.jpg?w=1380',
                        onTap: (){}),

                    Topdealpro(),

                    CategoryContainer(),

                    _buildImageBan(
                        image: 'https://img.freepik.com/premium-photo/photocomposition-horizontal-online-shopping-banner_23-2151201779.jpg?w=1380',
                        onTap: (){}),

                    _buildTopProductSection(_randomProducts!),

                    _buildImageBan(
                        image: 'https://img.freepik.com/free-psd/horizontal-banner-online-fashion-sale_23-2148585404.jpg?w=1380&t=st=1723447302~exp=1723447902~hmac=694489be864b8cb30972d1009bac97892be0c26db2e1e2389947d1ea20cd8625',
                        onTap: () {}),

                    _buildAllProductsSection(),

                  Container(
                    child: FutureBuilder<FestivalModal>(
                      future: _festivalFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (snapshot.hasError) {
                          return Center(child: Text('Error: ${snapshot.error}'));
                        }
                        if (!snapshot.hasData || snapshot.data!.festivalDataList.isEmpty) {
                          return Center(child: Text('No festival data found'));
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: snapshot.data!.festivalDataList.map((festivalData) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildBannerFestival(festivalData),
                                if (festivalData.festivalList.isNotEmpty)
                                FestivalProShowScreen(festivaldata: festivalData.festivalList),
                              ],
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),

                    _buildImageBan(
                        image: 'https://img.freepik.com/free-psd/horizontal-banner-online-fashion-sale_23-2148585404.jpg?w=1380&t=st=1723447302~exp=1723447902~hmac=694489be864b8cb30972d1009bac97892be0c26db2e1e2389947d1ea20cd8625',
                        onTap: () {}),

                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  List<ProductData> _getRandomProducts(
      List<ProductData> allProducts, int count) {
    allProducts.shuffle(Random());
    return allProducts.take(count).toList();
  }

  //////////////////////////////////////search bar

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.myThemeColor,
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: AppColors.myThemeColor,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(2),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: _isListening ? '  Listening....' : '  Search....',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 0),
                    ),
                    readOnly: true,

                    onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                SearchPage(searchQuery: _searchController.text),
                          ),
                        );
                    },

                  ),
                ),
              ),

              IconButton(
                onPressed: _isListening ? _stopListening : _startListening,
                icon: Icon(
                  _isListening ? Icons.mic : Icons.mic_off,
                  color: AppColors.red,
                ),
                tooltip: 'Listen',
              ),

              // IconButton(
              //   icon: Icon(Icons.camera_alt),
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) =>
              //             CameraScreen(cameraController: _cameraController),
              //       ),
              //     );
              //   },
              // ),

            ],
          ),
        ),
      ),
    );
  }

//////////////////////////////////////////////////// 2 fixed auction and festival


 /* Widget _buildCategoryRow() {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildCategoryItem(
              'Auction',
              AssetImage('assets/images/acution.png'),
              AuctionScreen()),
          _buildCategoryItem(
              'Festival',
              AssetImage('assets/images/festival.png'),
              FestivalScreen()),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String text, ImageProvider image, Widget navigateTo) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => navigateTo));
      },
      child: Container(
        width: 174,
        height: 200,
        child: AuctionContainer(
          imageUrl: image,
          textContent: text,
        ),
      ),
    );
  }
*/

  Widget _buildCategoryRow() {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildCategoryItem(
              'Auction',
              'https://www.pngmart.com/files/7/Mobile-Phone-Download-PNG-Image.png',
              AuctionScreen()),

          _buildCategoryItem(
              'Festival',
              'https://www.pngmart.com/files/7/Mobile-Phone-Download-PNG-Image.png',
              FestivalScreen()),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String text, String imageUrl, Widget navigateTo) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => navigateTo));
      },
      child: Container(
        width: 174,
        height: 200,
        child: AuctionContainer(
          imageUrl: imageUrl,
          textContent: text,
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////////////////////// get product all in row
  Widget _buildTopProductSection(List<ProductData> products) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Top Product",
                style: AppFonts.textTheme.titleSmall,),

              InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ViewAllProductScreen()));
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "View All",
                    style: GoogleFonts.labrada(fontSize: 12,
                        color: AppColors.blue,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),

            ],
          ),
        ),

        Container(
          margin: EdgeInsets.all(7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.white,
            border: Border.all(color:Colors.white , width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: products.map((product) {
                    return _buildProductContainer(product);
                  }).take(25).toList(),
            ),
          ),
        ),

      ],
    );
  }
///////////////////////////////////////////////////////////////////
  Widget _buildProductContainer(ProductData product) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ProductDetailPage(product: product, constants: Constants()),
          ),
        );
      },
      child: ProductContainer(
        title: product.productName,
        imageUrl: product.productImageURL,
        price: product.productVariantList.first.productPrice,
      ),
    );
  }

  ////////////////////////////////////////////////////////////////////////// get product in card view
  Widget _buildAllProductsSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "All Products",
                style: AppFonts.textTheme.titleSmall,
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ViewAllProductScreen()));
                },
                child: Text(
                  "View All",
                  style: GoogleFonts.labrada(fontSize: 12,
                      color: AppColors.blue,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ],
          ),
        ),

        Container(
          margin: EdgeInsets.all(7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.white,
            border: Border.all(color:Colors.white , width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 2,
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          height: 493, // Specify a fixed height
          child: AllProductsContainer(),
        ),
      ],
    );
  }
}



////////////////////////////////////////////////////////////////////////// image calling banner
Widget _buildImageBan({required String image, required VoidCallback onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 6,vertical: 5),
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.lightred.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 4), // changes position of shadow
          ),
        ],
      ),
      child: Image.network(
        image,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.image,
            size: 25,
            color: Colors.white,
          );
        },
      ),
    ),
  );
}


////////////////////////////////////////////////////////////////////

Widget buildBannerFestival(FestivalDataList festivalData) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 7,vertical: 5),
    height: 180,
    width: double.infinity,
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 2,
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Image.network(
      '${Constants().apiUrl}${festivalData.festivalBannerImg}',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return SizedBox(
            height: 180,
            width: double.infinity,
            child: Icon(
              Icons.image,
              size: 20,
              color: Colors.grey,
            ));
      },
    ),
  );
}



