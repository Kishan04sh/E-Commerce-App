
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:ecommerce/widgets/filter/categoeyFilter.dart';
import 'package:ecommerce/widgets/filter/filterOthion.dart';
import 'package:ecommerce/widgets/filter/priceFilter.dart';
import 'package:ecommerce/widgets/filter/sortpage.dart';
import 'package:flutter/material.dart';

import '../widgets/productCardItem2All/product_item2.dart';

class ViewAllProductScreen extends StatefulWidget {
  const ViewAllProductScreen({Key? key }) : super(key: key);

  @override
  _ViewAllProductScreenState createState() => _ViewAllProductScreenState();
}

class _ViewAllProductScreenState extends State<ViewAllProductScreen> {
  List<ProductData> _allProducts = [];
  List<ProductData> _filteredProducts = [];
  Map<String, bool> _categoryFilters = {};
  Map<String, bool> _subCategoryFilters = {};
  Map<String, bool> _attributeFilters = {};
  /////////////////////////////////////////////price
  double _currentMinPrice = 0;
  double _currentMaxPrice = 1000;
  double _minPrice = 0;
  double _maxPrice = 1000;
  Map<String, dynamic>? _filters;
//////////////////////////////////////////////search bar
  bool _isSearching = false;
  TextEditingController _searchController = TextEditingController();
  String _selectedSortOption = 'Price: High to Low';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    try {
      final productModel = await Api().getAllProducts();
      setState(() {
        _allProducts = productModel.productDataList;
        // Calculate dynamic min and max prices
        _maxPrice = _getMaxPrice(_allProducts);
        _currentMaxPrice = _maxPrice;
        _filteredProducts = _applyFilters(_allProducts); // Initialize filtered products
        _applySorting();
      });
    } catch (e) {
      // Handle error here
    }
  }

/////////////////////////////////////////////////////////

// get dynamic price
  double _getMaxPrice(List<ProductData> products) {
    double maxPrice = double.negativeInfinity;
    for (var product in products) {
      for (var variant in product.productVariantList) {
        double price = double.tryParse(variant.productPrice) ?? 0;
        if (price > maxPrice) {
          maxPrice = price;
        }
      }
    }
    return maxPrice;
  }

  // Utility method to get the minimum price of variants
  double _getMinPrice(List<ProductVariant> variants) {
    double minPrice = double.infinity;
    for (var variant in variants) {
      double price = double.tryParse(variant.productPrice) ?? double.infinity;
      if (price < minPrice) {
        minPrice = price;
      }
    }
    return minPrice;
  }

////////////////////////////////////////////////////////////////////////
  void _applySorting() {
    setState(() {
      if (_selectedSortOption == 'Price: High to Low') {
        _filteredProducts.sort((a, b) {
          double priceA = _getMinPrice(a.productVariantList);
          double priceB = _getMinPrice(b.productVariantList);
          return priceB.compareTo(priceA); // High to Low
        });
      } else if (_selectedSortOption == 'Price: Low to High') {
        _filteredProducts.sort((a, b) {
          double priceA = _getMinPrice(a.productVariantList);
          double priceB = _getMinPrice(b.productVariantList);
          return priceA.compareTo(priceB); // Low to High
        });
      }
    });
  }




////////////////////////////////////////////

  List<ProductData> _applyFilters(List<ProductData> products) {
    return products.where((product) {
      // Check category filter
      bool category = _categoryFilters.isEmpty ||
          (_categoryFilters[product.categoryId] ?? false);
      print('Category Matches: $category');

      // Check subcategory filter
      bool subCategoryMatches = _subCategoryFilters.isEmpty ||
          (_subCategoryFilters[product.subCategoryId] ?? false);
      print('SubCategory Matches: $subCategoryMatches');

      // Check price filter
      bool priceMatches = product.productVariantList.any((variant) {
        double price = double.tryParse(variant.productPrice) ?? 0.0;
        return price >= _currentMinPrice && price <= _currentMaxPrice;
      });
      print('Price Matches: $priceMatches');

      // Check attribute filters
      final productAttributes = product.productVariantList
          .expand((variant) => variant.productAttrList)
          .fold<Map<String, String>>({}, (map, attr) {
        map[attr.attributes.attrId] = attr.attributes.attrValue;
        return map;
      });

      bool matchesFilters = _filters?['attributes']?.entries.every((entry) {
        final attrId = entry.key;
        final selectedValues = entry.value as List<String>; // Ensure it's a List<String>
        final productValue = productAttributes[attrId];
        return selectedValues.isEmpty || (productValue != null && selectedValues.contains(productValue));
      }) ?? true;
      print('Attribute Matches: $matchesFilters');

      return category && subCategoryMatches && priceMatches && matchesFilters;
    }).toList();
  }



//////////////////////////////////////////////////////////
  Future<void> _openSortPage() async {
    final selectedOption = await showModalBottomSheet<String>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300, // Set the fixed height here
          child: Sortpage(currentSortOption: _selectedSortOption),
        );
      },
    );

    if (selectedOption != null) {
      setState(() {
        _selectedSortOption = selectedOption;
        _applySorting(); // Apply sorting when a new option is selected
      });
    }
  }

  //////////////////////////////////////////////////
  void _showPriceFilter() async {
    final result = await showModalBottomSheet<Map<String, double>>(
      context: context,
      builder: (BuildContext context) {
        return Pricefilter(
          minPrice: _minPrice,
          maxPrice: _maxPrice,
          currentMinPrice: _currentMinPrice,
          currentMaxPrice: _currentMaxPrice,
        );
      },
    );

    if (result != null) {
      setState(() {
        _currentMinPrice = result['min'] ?? _currentMinPrice;
        _currentMaxPrice = result['max'] ?? _currentMaxPrice;
        _filteredProducts = _applyFilters(_allProducts);
      });
    }
  }
//////////////////////////////////////////////////////////////


  void _showFilterPage() async {
    final filters = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => FilterPageO(initialFilters: _categoryFilters),
      ),
    );

    if (filters != null) {
      setState(() {
        _categoryFilters = filters['categoryFilters'] ?? {};
        _subCategoryFilters = filters['subCategoryFilters'] ?? {};
        _attributeFilters = filters['attributeFilters'] ?? {};
        _filteredProducts = _applyFilters(_allProducts);
        print('Filters applied: $_categoryFilters,$_subCategoryFilters,$_attributeFilters');
        print('Filtered products after applying filters: ${_filteredProducts.length}');
      });
    }
  }



/////////////////////////////////////////////////////////////////////
  void _showCategoryFilter() async {
    final filters = await showModalBottomSheet<Map<String, bool>>(
      context: context,
      builder: (BuildContext context) {
        return CategoryFilter(
          initialFilters: _categoryFilters,
        );
      },
    );
    if (filters != null) {
      setState(() {
        _categoryFilters = filters;
        _filteredProducts = _applyFilters(_allProducts);
      });
    }
  }


//////////////////////////////////////////////////////////////
// Method to filter products based on search input
  void _filterProducts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final productName = product.productName.toLowerCase();
        final productDescription = product.productDescription.toLowerCase();
        return productName.contains(query) || productDescription.contains(query);
      }).toList();
    });
  }

  ///////////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: _isSearching
            ? Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
            border: Border.all(color: Colors.orange, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.red.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
              height: 35,
              child: TextField(
                  controller: _searchController,
                  style: TextStyle(color: AppColors.myThemeColor),
                  decoration: InputDecoration(
                    hintText: '   Search...',
                    hintStyle: TextStyle(color: AppColors.myThemeColor[200]),
                    border: InputBorder.none,
                  ),
                  autofocus: true,
                  onChanged: (value) => _filterProducts(),
                ),
              )
            : Text(
          "All Products",
          style: AppFonts.textTheme.titleLarge,
        ),

        iconTheme: IconThemeData(color: AppColors.lightWhiteBg, size: 21),
        actions: [

          _isSearching
              ? IconButton(
                icon: Icon(Icons.close),
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searchController.clear();
                    _filteredProducts = _applyFilters(_allProducts);
                  });
            },
          )
              : IconButton(
                icon: Icon(Icons.search),
                onPressed: () {
                  setState(() {
                    _isSearching = true;
                  });
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // Filter options
          Container(
            height: 50,
            width: double.infinity,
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

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: _openSortPage,
                  child: Row(
                    children: [
                      Icon(Icons.archive_rounded, size: 15),
                      Text('Sort', style: AppFonts.textTheme.bodySmall),
                    ],
                  ),
                ),

                VerticalDivider(),

                GestureDetector(
                  onTap: _showCategoryFilter,
                  child: Row(
                    children: [
                      Text('Category', style: AppFonts.textTheme.bodySmall),
                      Icon(Icons.arrow_drop_down, size: 15),
                    ],
                  ),
                ),

                VerticalDivider(),

                GestureDetector(
                  onTap: _showPriceFilter,
                  child: Row(
                    children: [
                      Text('Price', style: AppFonts.textTheme.bodySmall),
                      Icon(Icons.arrow_drop_down, size: 15),
                    ],
                  ),
                ),

                VerticalDivider(),

                GestureDetector(
                  onTap: _showFilterPage,
                  child: Row(
                    children: [
                      Icon(Icons.filter_list, size: 15),
                      Text('Filters', style: AppFonts.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Grid product list
          Expanded(
            child: _allProducts.isEmpty
                ? Center(child: CircularProgressIndicator())
                : Container(
                    margin: EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                    ),
                    child: GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      children: List.generate(
                        _filteredProducts.length,
                        (index) => Container(
                          color: Colors.white,
                          child: ProductItem2(
                            product: _filteredProducts[index],
                            constants: Constants(),
                          ),
                        ),
                      ),
                      shrinkWrap: true,
                    ),
                  ),
          ),


        ],
      ),
    );
  }
}
