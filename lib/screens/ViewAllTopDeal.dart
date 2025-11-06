import 'dart:math';

import 'package:flutter/material.dart';
import '../Colors/app_colors.dart';
import '../models/TopDealModal.dart';
import '../utils/api.dart';
import '../widgets/filter/categoeyFilter.dart';
import '../widgets/filter/priceFilter.dart';
 import '../widgets/filter/sortpage.dart';
import '../widgets/productCardItem2All/product_itemTopDeal.dart';
import '../APPFont/appFont.dart';

class ViewAllTopDeal extends StatefulWidget {
  const ViewAllTopDeal({super.key});

  @override
  State<ViewAllTopDeal> createState() => _ViewAllTopDealState();
}

class _ViewAllTopDealState extends State<ViewAllTopDeal> {
  Future<TopDealResponse>? fetchTopDeal;
  Map<String, bool> _categoryFilters = {};
  bool _isSearching = false;
  bool _isPriceFiltered = false;
  final TextEditingController _searchController = TextEditingController();
  double _minPrice = 0;
  double _maxPrice = 10000;
  double _currentMinPrice = 0;
  double _currentMaxPrice = 10000;
  String? _sortOption = 'Price: High to Low';

  @override
  void initState() {
    super.initState();
    fetchTopDeal = Api().getTopDealsData();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {});
  }

//////////////////////////////////////////////////////////
  double _getMaxPrice(List<TopDealData> deals) {
    if (deals.isEmpty) {
      return 0.0;
    }
    return deals.map((deal) => double.tryParse(deal.productPrice) ?? 0.0).reduce(max);
  }

  Future<void> _showPriceFilter() async {
    final result = await showModalBottomSheet<Map<String, double>>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          child: Pricefilter(
            minPrice: _minPrice,
            maxPrice: _maxPrice,
            currentMinPrice: _currentMinPrice,
            currentMaxPrice: _currentMaxPrice,
          ),
        );
      },
    );
    if (result != null) {
      setState(() {
        _currentMinPrice = result['min']!;
        _currentMaxPrice = result['max']!;
        _isPriceFiltered = true;
      });
    }
  }
  void _clearPriceFilter() {
    setState(() {
      _currentMinPrice = _minPrice;
      _currentMaxPrice = _maxPrice;
      _isPriceFiltered = false;
    });
  }

/////////////////////////////////////////////////////////////////
  void _openSortPage() async {
    final String? selectedOption = await showModalBottomSheet<String>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          child: Sortpage(currentSortOption: _sortOption ?? 'Price: Low to High'),
        );
      },
    );

    if (selectedOption != null) {
      setState(() {
        _sortOption = selectedOption;
      });
    }
  }
/////////////////////////////////////////////////////////////////////////////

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
      });
    }
  }

//////////////////////////////////////////////////////////////////////
  List<TopDealData> _filterTopDeals(List<TopDealData> deals) {
    var filteredDeals = deals;

    // Apply category filter if there are any filters selected
    if (_categoryFilters.isNotEmpty) {
      filteredDeals = filteredDeals.where((deal) {
        return _categoryFilters[deal.categoryId] ?? false;
      }).toList();
    }

    if (_searchController.text.isNotEmpty) {
      filteredDeals = filteredDeals.where((deal) {
        return deal.productName
            .toLowerCase()
            .contains(_searchController.text.toLowerCase());
      }).toList();
    }

    if (_isPriceFiltered) {
      filteredDeals = filteredDeals.where((deal) {
        final productPrice = double.tryParse(deal.productPrice) ?? 0.0;
        return productPrice >= _currentMinPrice &&
            productPrice <= _currentMaxPrice;
      }).toList();
    }

    // Apply sorting
    if (_sortOption == 'Price: High to Low') {
      filteredDeals.sort((a, b) {
        final priceA = double.tryParse(a.productPrice) ?? 0.0;
        final priceB = double.tryParse(b.productPrice) ?? 0.0;
        return priceB.compareTo(priceA);
      });
    } else if (_sortOption == 'Price: Low to High') {
      filteredDeals.sort((a, b) {
        final priceA = double.tryParse(a.productPrice) ?? 0.0;
        final priceB = double.tryParse(b.productPrice) ?? 0.0;
        return priceA.compareTo(priceB);
      });
    }
    return filteredDeals;
  }



/////////////////////////////////////////////////////////////////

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
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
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
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: AppColors.myThemeColor),
                    border: InputBorder.none,
                  ),
                  autofocus: true,
                ),
              )
            : Text(
                "All Top Deal",
                style: AppFonts.textTheme.titleLarge,
              ),
        iconTheme: IconThemeData(color: Colors.white, size: 22),
        actions: [
          if (_isSearching)
            IconButton(
              icon: Icon(Icons.close),
              onPressed: () {
                setState(() {
                  _isSearching = false;
                  _searchController.clear();
                });
              },
            )
          else
            IconButton(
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
          Container(
            height: 45,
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
              ],
            ),
          ),

          SizedBox(height: 5),

          Expanded(
            child: FutureBuilder<TopDealResponse>(
              future: fetchTopDeal,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                      child: Text('Error fetching products: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return Center(child: Text('No data available'));
                } else {
                  List<TopDealData> topDealDataList = _filterTopDeals(snapshot.data!.topDealDataList);

                  double maxPrice = _getMaxPrice(topDealDataList);
                  print('Maximum price in filtered deals: \$${maxPrice.toStringAsFixed(2)}');

                  return GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    children: List.generate(
                      topDealDataList.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 1),
                        child: ProductItemTopDeal(product: topDealDataList[index]),
                      ),
                    ),
                  );
                }
              },
            ),
          ),


          if (_isPriceFiltered)
            Container(
              margin: EdgeInsets.all(16.0),
              child: ElevatedButton.icon(
                onPressed: _clearPriceFilter,
                icon: Icon(Icons.clear_all, color: Colors.white),
                label: Text('Clear Price Filter'),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red,
                  padding:
                      EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
            ),


        ],
      ),
    );
  }
}
