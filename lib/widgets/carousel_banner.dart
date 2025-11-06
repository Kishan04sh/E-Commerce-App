/*

import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/banner_data.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';

class CarouselBanner extends StatefulWidget {
  @override
  _CarouselBannerState createState() => _CarouselBannerState();
}

class _CarouselBannerState extends State<CarouselBanner> {
  late List<BannerData> bannerDataList = [];
  final Constants constants = Constants();
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    fetchBannerData();
  }

  Future<void> fetchBannerData() async {
    try {
      final api = Api();
      final banners = await api.fetchBannerData();
      setState(() {
        bannerDataList = banners;
      });
    } catch (e) {
      print('Error fetching banner data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200, // Set the height of the carousel
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: CarouselSlider(
              items: bannerDataList.map((banner) {
                return _buildCarouselItem('${constants.apiUrl}${banner.imgURL}');
              }).toList(),
              options: CarouselOptions(
                autoPlay: true,
                aspectRatio: 16 / 9,
                autoPlayCurve: Curves.fastOutSlowIn,
                autoPlayInterval: Duration(seconds: 2),
                autoPlayAnimationDuration: Duration(milliseconds: 500),
                enableInfiniteScroll: true,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentPage = index;
                  });
                },
              ),
            ),
          ),
          Positioned(
            bottom: 10, // Position the indicators at the bottom
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < bannerDataList.length; i++)
                  _buildIndicator(active: i == currentPage),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselItem(String imageUrl) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildIndicator({required bool active}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 3),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Colors.indigo[900] : Colors.grey,
      ),
    );
  }
}
*/


import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/banner_data.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
class CarouselBanner extends StatefulWidget {
  @override
  _CarouselBannerState createState() => _CarouselBannerState();
}

class _CarouselBannerState extends State<CarouselBanner> {
  late List<BannerData> bannerDataList = [];
  final Constants constants = Constants();
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    fetchBannerData();
  }

  Future<void> fetchBannerData() async {
    try {
      final api = Api();
      final banners = await api.fetchBannerData();
      setState(() {
        bannerDataList = banners;
      });
    } catch (e) {
      print('Error fetching banner data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200, // Set the height of the carousel
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: carousel_slider.CarouselSlider(
              items: bannerDataList.map((banner) {
                return _buildCarouselItem('${constants.apiUrl}${banner.imgURL}');
              }).toList(),
              options: carousel_slider.CarouselOptions(  // Use the alias here as well
                autoPlay: true,
                aspectRatio: 16 / 9,
                autoPlayCurve: Curves.fastOutSlowIn,
                autoPlayInterval: Duration(seconds: 2),
                autoPlayAnimationDuration: Duration(milliseconds: 500),
                enableInfiniteScroll: true,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentPage = index;
                  });
                },
              ),
            ),
          ),
          Positioned(
            bottom: 10, // Position the indicators at the bottom
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < bannerDataList.length; i++)
                  _buildIndicator(active: i == currentPage),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselItem(String imageUrl) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildIndicator({required bool active}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 3),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? Colors.indigo[900] : Colors.grey,
      ),
    );
  }
}
