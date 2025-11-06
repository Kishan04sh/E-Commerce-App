import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/auction_product_model.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:readmore/readmore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/BidTopFiveModal.dart';
import '../../widgets/Auction_pages/bid_BuyWigdet.dart';

class ActionProDetails extends StatefulWidget {
  final AuctionProduct product;

  ActionProDetails({required this.product});

  @override
  State<ActionProDetails> createState() => _ActionProDetailsState();
}

class _ActionProDetailsState extends State<ActionProDetails> {
  Future<BiddingApiResponse?>? futureBids;
  late SharedPreferences prefsManager;
  final TextEditingController bidController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializePrefs();
    loadbid();
  }
  Future<void> loadbid() async{
    setState(() {
      futureBids = Api().getTopFiveBids(auctionApprovalId: widget.product.auctionApprovalId);
    });
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  String _formatTime(String timeString) {
    try {
      final time = DateFormat('HH:mm:ss').parse(timeString);
      return DateFormat('h:mm a').format(time);
    } catch (e) {
      return timeString;
    }
  }

///////////////////////////////////////////////
  Future<void> _initializePrefs() async {
    prefsManager = await SharedPreferences.getInstance();
  }

////////////////////////////////////////////////////
  Future<void> _submitBid() async {
    String? userId = prefsManager.getString('user_id');
    if (userId == null || userId.isEmpty) {
      _showSnackBar('user id is null ');
      return;
    }
    final auctionApprovalId = widget.product.auctionApprovalId;
    final bidAmount = bidController.text;
    try {
      final response = await Api().SaveBidAmount(
        userId: userId,
        auctionApprovalId: auctionApprovalId,
        amount: bidAmount,
      );
      if (response['status'] == 'success') {
        _showSnackBar(response['message']);
      } else {
        _showSnackBar(response['message']);
      }
    } catch (e) {
      _showSnackBar('Error to fetch top rank: $e');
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(
          'Action Product',
          style: AppFonts.textTheme.titleLarge,
        ),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg, size: 22),
      ),


      body: SingleChildScrollView(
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

              SizedBox(
                height: 250,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Stack(
                    children: [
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
                        child: GestureDetector(
                          onTap: () {

                          },
                          child: Image.network(
                            '${Constants().apiUrl}${widget.product
                                .auctionImage}',
                            height: 250,
                            width: double.infinity,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: SizedBox(
                                  height: 200,
                                  width: double.infinity,
                                  child: Icon(
                                    Icons.image,
                                    color: Colors.white,
                                    size: 50,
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
                            horizontal: 6, vertical: 2),
                        child: Text(
                          widget.product.productName,
                          style: AppFonts.textTheme.titleMedium,
                          //overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        child: Row(
                          children: [
                            Text(
                              '₹${widget.product.price}/-',
                              style: AppFonts.textTheme.titleMedium,

                            ),

                            SizedBox(width: 5),

                            Text(
                              '₹${widget.product.price}/-',
                              style: GoogleFonts.labrada(
                                color: Colors.black54,
                                fontSize: 12,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),

                            SizedBox(width: 8),

                            Text(
                              '10% off',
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
                        padding: EdgeInsets.symmetric(
                            horizontal: 6, vertical: 1),
                        child: Text(
                            'Free Delivery',
                            style: AppFonts.textTheme.titleMedium
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6, vertical: 1),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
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


              SizedBox(height: 5),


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
                            horizontal: 6, vertical: 2),
                        child: Text(
                            'Product Details:',
                            style: AppFonts.textTheme.titleMedium
                        ),
                      ),


                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: widget.product.auctionVariantList
                                  .length,
                              itemBuilder: (context, index) {
                                final attribute = widget.product
                                    .auctionVariantList[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 4.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${attribute.attrKey}: ${attribute
                                            .attrValue}',
                                        style: AppFonts.textTheme.labelSmall,
                                      ),
                                      SizedBox(width: 20),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),


              SizedBox(height: 5),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: _buildTopFiveBid(),),

              SizedBox(height: 5),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: BidWidget(
                  bidController: bidController,
                  onBidPlaced: (userId, auctionApprovalId, amount) async {
                    await _submitBid();
                    bidController.clear();
                    loadbid();
                  },
                ),
              ),


              SizedBox(height: 5),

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
                          Text('Description :',
                            style: AppFonts.textTheme.titleMedium,),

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
                  )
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
                          Icon(Icons.thumb_up, color: AppColors.blue,
                              size: 20.0),
                          Text('Lowest Price', style: AppFonts.textTheme
                              .labelSmall,),
                        ],
                      ),

                      Divider(color: Colors.black87,),

                      Column(
                        children: [
                          Icon(Icons.money, color: AppColors.blue, size: 20.0),
                          Text('Cash on Delivery', style: AppFonts.textTheme
                              .labelSmall,),
                        ],
                      ),

                      Divider(color: Colors.black87,),

                      Column(
                        children: [
                          Icon(Icons.refresh, color: AppColors.blue,
                              size: 20.0),
                          Text('7-day Returns', style: AppFonts.textTheme
                              .labelSmall,),
                        ],
                      ),

                    ],
                  ),
                ),
              ),

              SizedBox(height: 16),


            ],
          ),
        ),
      ),
    );
  }

//////////////////////////////////////////
  Widget _buildTopFiveBid() {
    return Container(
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
      child: FutureBuilder<BiddingApiResponse?>(
        future: futureBids,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: Text('no bid are present'));
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final biddingApiResponse = snapshot.data;
            if (biddingApiResponse != null && biddingApiResponse.bidingDataList.isNotEmpty) {

              return ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: biddingApiResponse.bidingDataList.length,

                separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey[300]),

                itemBuilder: (context, index) {
                  final bid = biddingApiResponse.bidingDataList[index];
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                    tileColor: index % 2 == 0 ? Colors.grey[100] : Colors.white,
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Rank: ${index + 1}',
                          style: AppFonts.textTheme.titleMedium,),

                        Text('Date: ${_formatDate(bid.date)}',
                            style: GoogleFonts.labrada(fontSize: 10, color: Colors.grey[900])),
                      ],
                    ),

                    subtitle: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Amount: ${bid.amount},',style: AppFonts.textTheme.bodySmall,),
                        Text('Time: ${_formatTime(bid.time)}',
                            style: GoogleFonts.labrada(fontSize: 10, color: Colors.grey[900])),
                      ],
                    ),


                  );
                },
              );
            } else {
              return Center(child: Text('No bids found.'));
            }
          } else {
            return Center(child: Text('No data available.'));
          }
        },
      ),
    );
  }
}