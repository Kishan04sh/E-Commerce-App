import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../../APPFont/appFont.dart';
import '../../models/wishlistmodel.dart';
import '../../utils/SharedPreferencesManager.dart';
import '../../utils/api.dart';
import '../../widgets/productCardItem2All/wishlistItem_card.dart';

class WishlistScreen extends StatefulWidget {
  final bool showAppBar;

  WishlistScreen({required this.showAppBar});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  late SharedPreferencesManager prefsManager;
  List<WishlistItem> wishlistItems = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
    fetchWishlistData();
  }

  Future<void> fetchWishlistData() async {
    String? userId = await prefsManager.getUserId();
    print('userId $userId');
    if (userId == null) {
      // Handle the case where userId is null
      setState(() {
        isLoading = false;
      });
      return;
    }
    setState(() {
      isLoading = true;
    });
    try {
      Api api = Api();
      Map<String, dynamic> result = await api.getWishlistData(userId);
      WishlistModel wishlistModel = WishlistModel.fromJson(result);
      setState(() {
        wishlistItems = wishlistModel.wishlistDataList;
        isLoading = false;
      });
      print("wishlist items $wishlistItems");
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error fetching wishlist data: $e');
    }
  }

  ///////////////////////////////////////////
  void _removeItem(String wishlistId) {
    setState(() {
      wishlistItems.removeWhere((item) => item.wishlistId == wishlistId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              backgroundColor: AppColors.myThemeColor,
              title: Text(
                'Wishlist',
                style: AppFonts.textTheme.titleLarge,
              ),
              iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
            )
          : null,
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : wishlistItems.isEmpty
              ? Center(child: Text('No items in your wishlist'))
              : Container(
                  margin: EdgeInsets.symmetric(horizontal: 9,vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[50],

                  ),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 4.0,
                      mainAxisSpacing: 4.0,
                    ),
                    itemCount: wishlistItems.length,
                    itemBuilder: (context, index) {
                      WishlistItem item = wishlistItems[index];
                      return WishlistItemCard(
                        item: item,
                        onDelete: _removeItem,
                      );
                    },
                  ),
                ),
    );
  }
}
