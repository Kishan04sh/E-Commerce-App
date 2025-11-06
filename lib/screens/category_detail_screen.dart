import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/models/sub_category.dart';
import 'package:ecommerce/screens/product_Details_Page/product_detail_page.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryDetailScreen extends StatefulWidget {
  final String name;
  final String categoryId;

  const CategoryDetailScreen({Key? key, required this.name, required this.categoryId}) : super(key: key);

  @override
  _CategoryDetailScreenState createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  List<SubCategory> subcategories = [];
  List<ProductData> products = [];
  bool isLoading = false;
  String? errorMessage;
  String? selectedSubCategoryId;
  Constants constants = Constants();
  final Api api = Api();


  @override
  void initState() {
    super.initState();
    fetchSubcategories();
    _fetchData();
    print('category id ${widget.categoryId}');
  }
/////////////////////////////////////////////subcategory product
  Future<void> fetchSubcategories() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      final Map<String, dynamic> response = await Api().fetchSubCategories(category_id: widget.categoryId);
      final List<dynamic> subcategoriesData = response['subCategoryList'];
      setState(() {
        subcategories = subcategoriesData.map((json) => SubCategory.fromJson(json)).toList();
        isLoading = false;
      });
        } catch (e) {
      print('Error fetching subcategories: $e');
      setState(() {
        isLoading = false;
        errorMessage = 'Error fetching subcategories';
      });
    }
  }
//////////////////////////////////////////////////////// category product
  Future<void> _fetchData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      final productModel = await Api().fetchProductsByCategoryId(widget.categoryId);
      setState(() {
        products = productModel.productDataList;
        isLoading = false;
      });
        } catch (e) {
      print('Error fetching product data: $e');
      setState(() {
        errorMessage = 'Error fetching product data';
        isLoading = false;
      });
    }
  }
//////////////////////////////////////////////////// fetch subcategory
  Future<void> _fetchSubcategoryProducts(String subCategoryId) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
      selectedSubCategoryId = subCategoryId;
    });
    try {
      final productModel = await api.fetchProductsBySubcategory(subCategoryId);
      if (productModel.productDataList.isNotEmpty) {
        setState(() {
          products = productModel.productDataList;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'No products found for this subcategory';
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error fetching products by subcategory: $e');
      setState(() {
        errorMessage = 'Error fetching products by subcategory';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
        title: Text(widget.name,style: AppFonts.textTheme.titleLarge,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,),
      ),

      body: errorMessage != null
          ? Center(child: Text(errorMessage!))
          : isLoading
          ? Center(child: CircularProgressIndicator())
          : subcategories.isEmpty
          ? Center(child: Text('No subcategories available'))
          : Column(
          children: [

            Container(
              height: 95,
              decoration: BoxDecoration(
                color: Colors.white70,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 4,
                    offset: Offset(0, 2), // Shadow position
                  ),
                ],
              ),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: subcategories.length,
                itemBuilder: (BuildContext context, int index) {
                  final SubCategory subcategory = subcategories[index];
                  final bool isSelected = subcategory.subCategoryId == selectedSubCategoryId;
                  return SubCategoryItem(
                    subcategory: subcategory,
                    onTap: () => _fetchSubcategoryProducts(subcategory.subCategoryId),
                    isSelected: isSelected,
                  );
                },
              ),
            ),




            Expanded(
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: products.length,
                  itemBuilder: (BuildContext context, int index) {
                    final ProductData product = products[index];

                    print('Pro ${product.productVariantList[0].varientImgList[0].variantImgUrl}');

                    return Container(
                      color: Colors.grey[200],
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                              builder: (context) => ProductDetailPage(product: product, constants: constants),
                          ),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: Colors.white70,
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Container(
                                width: double.infinity,
                                height: 80,
                                margin: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    topRight: Radius.circular(8),
                                  ),
                                ),
                                child: product.productImageURL.isNotEmpty
                                    ? Image.network(
                                  '${constants.apiUrl}${product.productImageURL}',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(
                                      Icons.image_rounded,
                                      color: Colors.white,
                                      size: 30,
                                    );
                                  },
                                )
                                    : Icon(
                                  Icons.image_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),


                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                child: Text(
                                  product.productName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppFonts.textTheme.labelSmall

                                ),
                              ),

                              SizedBox(height: 4),

                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                                child: Row(
                                  children: [
                                    Text(
                                      '₹${product.productVariantList[0].productPrice}/-',
                                      style: GoogleFonts.labrada(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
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
                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 1),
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
                    );
                  },
                ),
              ),

        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////subcategory


class SubCategoryItem extends StatelessWidget {
  final SubCategory subcategory;
  final VoidCallback onTap;
  final bool isSelected;
  const SubCategoryItem({
    Key? key,
    required this.subcategory,
    required this.onTap,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(9.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(color: AppColors.myThemeColor, width: 1.5)
                    : Border.all(color: Colors.grey, width: 1.0),
                //border: Border.all(width: 1, color: AppColors.myThemeColor),
              ),
              child: CircleAvatar(
                backgroundColor: AppColors.lightWhiteBg,
                radius: 25,
                child: Image.network(
                  '${Constants().apiUrl}${subcategory.subCategoryImgUrl}',
                  width: 35,
                  height: 35,
                  errorBuilder: (context,error,stackTrace){
                    return Icon(
                      Icons.image,
                      size: 20,
                      color: Colors.white60,
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: 3,),

            Text(
              subcategory.subCategoryName,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: AppFonts.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
