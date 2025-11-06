import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/models/auction_product_model.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:ecommerce/widgets/Auction_pages/auction_item_layout.dart';
import 'package:flutter/material.dart';

import '../Colors/app_colors.dart';
import '../widgets/Auction_pages/WinnerAction.dart';

class AuctionScreen extends StatefulWidget {
  @override
  State<AuctionScreen> createState() => _AuctionScreenState();
}

class _AuctionScreenState extends State<AuctionScreen> {
  List<AuctionProduct> _auctionProducts = [];

  Future<void> _fetchAuctionProducts() async {
    try {
      final products = await Api().fetchAllAuctionProducts(); // Call the auction API
      setState(() {
        _auctionProducts = products;
      });
    } catch (e) {
      print('Error fetching auction products: $e');
      if (e is Exception) {
        print('Exception type: ${e.runtimeType}');
        print('Exception message: ${e.toString()}');
      }
      // Handle error as needed
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchAuctionProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text("Auction", style: AppFonts.textTheme.titleLarge,),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg, size: 22),
        actions: [
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=> WinnerAcution()));
          }, icon: Icon(Icons.shopping_cart_sharp)),

        ],
      ),
      body: _auctionProducts.isEmpty
          ? Center(
              child: Text('No Auction Available'),
            )
          : Container(
              margin: EdgeInsets.symmetric(horizontal: 6,vertical: 3),
              child: GridView.builder(
                itemCount: _auctionProducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    child: AuctionItemLayout(
                      auctionProduct: _auctionProducts[index],
                    ),
                  );
                },
              ),
            ),
    );
  }
}
