


import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
import '../../Colors/app_colors.dart';
import '../../constant/constant.dart';
import '../../models/product_model.dart';
import '../../widgets/productCardItem2All/product_item2.dart';
import '../cart_screen.dart';

class SearchPage extends StatefulWidget {
  final String searchQuery;

  SearchPage({required this.searchQuery});

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<ProductData> _allProducts = [];
  List<ProductData> _filteredProducts = [];
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery);
    fetchProduct();
  }

  Future<void> fetchProduct() async {
    try {
      final productModel = await Api().getAllProducts();
      setState(() {
        _allProducts = productModel.productDataList;
        _performSearch(); // Perform initial search
      });
    } catch (e) {
      print('Network error: $e');
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final productName = product.productName.toLowerCase();
        final productDescription = product.productDescription.toLowerCase();
        return productName.contains(query) || productDescription.contains(query);
      }).toList();
    });
    print('Searching for "$query" resulted in ${_filteredProducts.length} products.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.sky,
        title: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.white,
            border: Border.all(color: AppColors.blue, width: 1),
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextField(
              controller: _searchController,
              style: TextStyle(color: AppColors.blue),
              decoration: InputDecoration(
                hintText: '  Search...',
                hintStyle: TextStyle(color: AppColors.sky),
                border: InputBorder.none,
              ),
              onChanged: (value) => _performSearch(), // Perform search on every text change
              autofocus: true,
            ),
          ),
        ),
        iconTheme: IconThemeData(color: AppColors.blue, size: 22),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: _allProducts.isEmpty
          ? Center(child: CircularProgressIndicator())
          : _filteredProducts.isEmpty
              ? Center(child: Text('No search results found'))
              : Expanded(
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
                  ),
                ),
    );
  }
}
