

import 'package:ecommerce/APPFont/appFont.dart';
import 'package:flutter/material.dart';

class Pricefilter extends StatefulWidget {
  final double minPrice;
  final double maxPrice;
  final double currentMinPrice;
  final double currentMaxPrice;

  const Pricefilter({
    Key? key,
    required this.minPrice,
    required this.maxPrice,
    required this.currentMinPrice,
    required this.currentMaxPrice,
  }) : super(key: key);

  @override
  State<Pricefilter> createState() => _PricefilterState();
}

class _PricefilterState extends State<Pricefilter> {
  late double _currentMinPrice;
  late double _currentMaxPrice;

  @override
  void initState() {
    super.initState();
    _currentMinPrice = widget.currentMinPrice;
    _currentMaxPrice = widget.currentMaxPrice;
  }

  // void _clearFilters() {
  //   setState(() {
  //     _currentMinPrice = widget.currentMinPrice;
  //     _currentMaxPrice = widget.currentMaxPrice;
  //   });
  // }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'PRICE',
          style: AppFonts.textTheme.titleSmall,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.black54),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(),

            Text(
              'Select Price Range',
              style: AppFonts.textTheme.titleMedium,
            ),

            SizedBox(height: 20),

            RangeSlider(
              values: RangeValues(_currentMinPrice, _currentMaxPrice),
              min: widget.minPrice,
              max: widget.maxPrice,
              divisions: 100,
              labels: RangeLabels(
                '₹${_currentMinPrice.toStringAsFixed(0)}',
                '₹${_currentMaxPrice.toStringAsFixed(0)}',
              ),
              onChanged: (RangeValues values) {
                setState(() {
                  _currentMinPrice = values.start;
                  _currentMaxPrice = values.end;
                });
              },
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${_currentMinPrice.toStringAsFixed(0)}',
                  style: AppFonts.textTheme.titleMedium,
                ),

                Text(
                  '₹${_currentMaxPrice.toStringAsFixed(0)}',
                  style: AppFonts.textTheme.titleMedium,
                ),
              ],
            ),

            Spacer(),

            Divider(),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, {
                        'min': _currentMinPrice,
                        'max': _currentMaxPrice
                      });
                    },
                    child: Text(
                      'Apply',
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
