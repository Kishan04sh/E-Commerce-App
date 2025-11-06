/*
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/auction_product_model.dart';


import '../../APPFont/appFont.dart';
import '../../screens/product_Details_Page/action_pro_details.dart';

class AuctionItemLayout extends StatefulWidget {
  final AuctionProduct auctionProduct;

  const AuctionItemLayout({
    Key? key,
    required this.auctionProduct,
  }) : super(key: key);

  @override
  State<AuctionItemLayout> createState() => _AuctionItemLayoutState();
}

class _AuctionItemLayoutState extends State<AuctionItemLayout> {
  final Constants constants = Constants();
  late Timer _timer;
  late DateTime _startTime;
  late DateTime _endTime;
  late Duration _timeRemaining;
  bool _auctionStarted = false;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
  }

  void _initializeTimer() {
    final auctionDate = DateFormat('yyyy-MM-dd').parse(widget.auctionProduct.auctionDate);
    final auctionTime = DateFormat('HH:mm:ss').parse(widget.auctionProduct.startTime);
    _startTime = DateTime(
      auctionDate.year,
      auctionDate.month,
      auctionDate.day,
      auctionTime.hour,
      auctionTime.minute,
      auctionTime.second,
    );

    _endTime = _startTime.add(Duration(hours: int.parse(widget.auctionProduct.auctiontime)));
    _timeRemaining = _startTime.difference(DateTime.now());
    if (_timeRemaining.isNegative) {
      _auctionStarted = true;
      _timeRemaining = _endTime.difference(DateTime.now());
    }

    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    const oneSecond = Duration(seconds: 1);
    _timer = Timer.periodic(oneSecond, (timer) {
      setState(() {
        if (_auctionStarted) {
          _timeRemaining = _endTime.difference(DateTime.now());
        } else {
          _timeRemaining = _startTime.difference(DateTime.now());
          if (_timeRemaining.isNegative) {
            _auctionStarted = true;
            _timeRemaining = _endTime.difference(DateTime.now());
          }
        }
      });

      if (_timeRemaining.isNegative) {
        _timer.cancel();
      }
    });
  }

  String _formatTime(Duration duration) {
    final hours = duration.inHours.remainder(24);
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }



  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(3),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.white,width: 1),
          borderRadius: BorderRadius.circular(3),
          boxShadow: [
            BoxShadow(
              color: Colors.grey[600]!.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(0, 1),
            )
          ]
      ),

      child: GestureDetector(
        onTap: (){
          (_auctionStarted) ?
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ActionProDetails(product: widget.auctionProduct)),
          ) : null;

        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 90,
              margin: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                ),
              child: Image.network(
                '${constants.apiUrl}${widget.auctionProduct.auctionImage}',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    height: 90,
                    child: Icon(
                      Icons.image,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              child: Text(
                widget.auctionProduct.productName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.textTheme.labelSmall,
              ),
            ),


            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              child: Row(
                children: [
                  Text(
                    '₹${widget.auctionProduct.price}/-',
                    style: AppFonts.textTheme.titleSmall,
                  ),

                  SizedBox(width: 5),

                  Text(
                    '₹${widget.auctionProduct.price}/-',
                    style: GoogleFonts.labrada(
                      color: Colors.red,
                      fontSize: 9,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),

                  SizedBox(width: 5),

                  Text(
                    '10% off',
                    style: AppFonts.textTheme.labelSmall,
                  ),
                ],
              ),
            ),

            SizedBox(height: 2),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              child: Text(
                '₹${widget.auctionProduct.price}/- with Start offer price',
                style: GoogleFonts.labrada(
                  color: AppColors.blue,
                  fontSize: 10,
                ),
              ),
            ),

            SizedBox(height: 2),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text(
                'Free Delivery',
                style: GoogleFonts.labrada(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 2),


            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  child: Text(
                    'Start Date: ${widget.auctionProduct.auctionDate}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.labrada(
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                      color: Colors.black,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  child: Text(
                    'Start Time: ${widget.auctionProduct.startTime}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.labrada(
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                      color: Colors.black,
                    ),
                  ),
                ),

                if (!_auctionStarted)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    child: Text(
                      'Bid duration: ${widget.auctionProduct.auctiontime} Hours',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.labrada(
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                      ),
                    ),
                  ),

              ],
            ),

            SizedBox(height: 5,),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 13),
              decoration: BoxDecoration(
                color: _auctionStarted ? AppColors.gray : AppColors.lightred,
                border: Border.all(color: AppColors.lightWhiteBg, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [

                  if (_auctionStarted)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 2),
                      child: Text(
                        'Let\'s start your bidding!',
                        style: GoogleFonts.labrada(
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: AppColors.red,
                        ),
                      ),
                    ),

                  if (!_auctionStarted)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 2),
                      child: Text(
                        'Time left to start:',
                        style: GoogleFonts.labrada(
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),
                    ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.access_time,
                        color: Colors.black54,
                        size: 11,
                      ),
                      SizedBox(width: 8),
                      Text(
                        _formatTime(_timeRemaining),
                        style: GoogleFonts.labrada(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
*/


import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/auction_product_model.dart';

import '../../APPFont/appFont.dart';
import '../../screens/product_Details_Page/action_pro_details.dart';

class AuctionItemLayout extends StatefulWidget {
  final AuctionProduct auctionProduct;

  const AuctionItemLayout({
    Key? key,
    required this.auctionProduct,
  }) : super(key: key);

  @override
  State<AuctionItemLayout> createState() => _AuctionItemLayoutState();
}

class _AuctionItemLayoutState extends State<AuctionItemLayout> {
  final Constants constants = Constants();
  late Timer _timer;
  late DateTime _startTime;
  late DateTime _endTime;
  late Duration _timeRemaining;
  bool _auctionStarted = false;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
  }

  void _initializeTimer() {
    final auctionDate = DateFormat('yyyy-MM-dd').parse(widget.auctionProduct.auctionDate);
    final auctionTime = DateFormat('HH:mm:ss').parse(widget.auctionProduct.startTime);
    _startTime = DateTime(
      auctionDate.year,
      auctionDate.month,
      auctionDate.day,
      auctionTime.hour,
      auctionTime.minute,
      auctionTime.second,
    );

    _endTime = _startTime.add(Duration(hours: int.parse(widget.auctionProduct.auctiontime)));
    _timeRemaining = _startTime.difference(DateTime.now());
    if (_timeRemaining.isNegative) {
      _auctionStarted = true;
      _timeRemaining = _endTime.difference(DateTime.now());
    }

    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    const oneSecond = Duration(seconds: 1);
    _timer = Timer.periodic(oneSecond, (timer) {
      setState(() {
        if (_auctionStarted) {
          _timeRemaining = _endTime.difference(DateTime.now());
        } else {
          _timeRemaining = _startTime.difference(DateTime.now());
          if (_timeRemaining.isNegative) {
            _auctionStarted = true;
            _timeRemaining = _endTime.difference(DateTime.now());
          }
        }
      });

      if (_timeRemaining.isNegative) {
        _timer.cancel();
      }
    });
  }

  String _formatTime(Duration duration) {
    final hours = duration.inHours.remainder(24);
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String _formatDate(String date) {
    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd/MM/yyyy').format(parsedDate);
  }

  String _formatTimeString(String time) {
    final parsedTime = DateFormat('HH:mm:ss').parse(time);
    return DateFormat('h:mm a').format(parsedTime);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(3),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.white, width: 1),
          borderRadius: BorderRadius.circular(3),
          boxShadow: [
            BoxShadow(
              color: Colors.grey[600]!.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(0, 1),
            )
          ]),
      child: GestureDetector(
        onTap: () {
          (_auctionStarted)
              ? Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ActionProDetails(product: widget.auctionProduct)),
          )
              : null;
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 90,
              margin: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: Image.network(
                '${constants.apiUrl}${widget.auctionProduct.auctionImage}',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    height: 90,
                    child: Icon(
                      Icons.image,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              child: Text(
                widget.auctionProduct.productName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.textTheme.labelSmall,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              child: Row(
                children: [
                  Text(
                    '₹${widget.auctionProduct.price}/-',
                    style: AppFonts.textTheme.titleSmall,
                  ),
                  SizedBox(width: 5),
                  Text(
                    '₹${widget.auctionProduct.price}/-',
                    style: GoogleFonts.labrada(
                      color: Colors.red,
                      fontSize: 9,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '10% off',
                    style: AppFonts.textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            SizedBox(height: 2),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7, vertical: 1),
              child: Text(
                '₹${widget.auctionProduct.price}/- with Start offer price',
                style: GoogleFonts.labrada(
                  color: AppColors.blue,
                  fontSize: 10,
                ),
              ),
            ),
            SizedBox(height: 2),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              child: Text(
                'Free Delivery',
                style: GoogleFonts.labrada(
                  color: Colors.black54,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 2),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  child: Text(
                    'Start Date: ${_formatDate(widget.auctionProduct.auctionDate)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.labrada(
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                      color: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  child: Text(
                    'Start Time: ${_formatTimeString(widget.auctionProduct.startTime)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.labrada(
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                      color: Colors.black,
                    ),
                  ),
                ),
                if (!_auctionStarted)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    child: Text(
                      'Bid duration: ${widget.auctionProduct.auctiontime} Hours',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.labrada(
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 5),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 13),
              decoration: BoxDecoration(
                color: _auctionStarted ? AppColors.gray : AppColors.lightred,
                border: Border.all(color: AppColors.lightWhiteBg, width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  if (_auctionStarted)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 2),
                      child: Text(
                        'Let\'s start your bidding!',
                        style: GoogleFonts.labrada(
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: AppColors.red,
                        ),
                      ),
                    ),
                  if (!_auctionStarted)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 2),
                      child: Text(
                        'Time left to start:',
                        style: GoogleFonts.labrada(
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding:
                        const EdgeInsets.only(left: 15, top: 1, bottom: 2),
                        child: Icon(
                          _auctionStarted
                              ? Icons.hourglass_bottom
                              : Icons.hourglass_top,
                          color: _auctionStarted
                              ? AppColors.blue
                              : AppColors.red,
                          size: 12,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            right: 18, left: 18, top: 1, bottom: 2),
                        child: Text(
                          _timeRemaining.isNegative
                              ? 'Auction Started'
                              : _formatTime(_timeRemaining),
                          style: GoogleFonts.labrada(
                            fontWeight: FontWeight.w500,
                            fontSize: 10,
                            color: AppColors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
