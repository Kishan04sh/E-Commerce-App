

/*

import 'package:ecommerce/widgets/productAll/product_itemTopDeal.dart';
import 'package:flutter/material.dart';
import '../Colors/app_colors.dart';
import '../models/TopDealModal.dart';
import '../utils/api.dart';
import 'ViewAllTopDeal.dart';


class Topdealpro extends StatefulWidget {
  const Topdealpro({super.key});

  @override
  State<Topdealpro> createState() => _TopdealproState();
}

class _TopdealproState extends State<Topdealpro> {
  Future<TopDealResponse>? fetchTopDeal;

  @override
  void initState() {
    super.initState();
    fetchTopDeal = Api().getTopDealsData();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Colors.white),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.myThemeColor[300],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Top Deal",
                    style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white70,
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ViewAllTopDeal()));
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "View All",
                          style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          FutureBuilder<TopDealResponse>(
            future: fetchTopDeal,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: Text('Loading data '));
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data == null) {
                return Center(child: Text('No Data Available'));
              } else {
                List<TopDealData> topDealDataList = snapshot.data!.topDealDataList;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: topDealDataList.map((topDeal) {
                      return ProductItemTopDeal(product: topDeal);
                    }).take(25).toList(),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
*/



import 'dart:async';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/widgets/productCardItem2All/product_itemTopDeal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Colors/app_colors.dart';
import '../../models/TopDealModal.dart';
import '../../utils/api.dart';
import '../../screens/ViewAllTopDeal.dart';

class Topdealpro extends StatefulWidget {
  const Topdealpro({super.key});

  @override
  State<Topdealpro> createState() => _TopdealproState();
}

class _TopdealproState extends State<Topdealpro> {
  Future<TopDealResponse>? fetchTopDeal;
  late Timer _timer;
  Duration _remainingTime = Duration.zero;

  void _startTimer() {
    _calculateRemainingTime();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _remainingTime = _remainingTime - Duration(seconds: 1);
        if (_remainingTime.isNegative || _remainingTime.inSeconds == 0) {
          _calculateRemainingTime();
        }
      });
    });
  }

  void _calculateRemainingTime() {
    final now = DateTime.now();
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    _remainingTime = endOfDay.difference(now);
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "${hours}Hrs  ${minutes}Mins  ${seconds}Secs";
  }

  @override
  void initState() {
    super.initState();
    fetchTopDeal = Api().getTopDealsData();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<TopDealResponse>(
      future: fetchTopDeal,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: Text('Loading data '));
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data == null || snapshot.data!.topDealDataList.isEmpty) {
          return SizedBox.shrink();
        } else {
          List<TopDealData> topDealDataList = snapshot.data!.topDealDataList;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 1),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        image: DecorationImage(
                          image: AssetImage('assets/images/bg2.png'), // Path to your background image
                          fit: BoxFit.cover, // Adjust the image fit as needed
                        ),
                      ),

                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            child: CircleAvatar(
                              radius: 25,
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/img.png',
                                  fit: BoxFit.cover,
                                  width: 50, // Adjust according to the radius
                                  height: 50, // Adjust according to the radius
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Top Sales End in:",
                                    style: GoogleFonts.labrada(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  SizedBox(height: 1,),

                                  Text(
                                    "${_formatDuration(_remainingTime)}",
                                    style: GoogleFonts.abel(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    ),

                                  ),

                                ],
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                  ],
                ),


                SizedBox(height: 5,),
            ///////////////////////////////////////////////////////// top deal card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Top Deal",
                        style: AppFonts.textTheme.titleSmall,
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ViewAllTopDeal(),
                            ),
                          );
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
                  margin: EdgeInsets.all(2),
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
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 3),
                      child: Row(
                        children: topDealDataList.map((topDeal) {
                          return ProductItemTopDeal(product: topDeal);
                        }).take(25).toList(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}


