
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/widgets/productCardItem2All/festivalproshowlist.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/utils/api.dart';
import '../models/festival_modal.dart';

class FestivalScreen extends StatefulWidget {
  @override
  _FestivalScreenState createState() => _FestivalScreenState();
}

class _FestivalScreenState extends State<FestivalScreen> {
  late Future<FestivalModal> _festivalFuture;

  @override
  void initState() {
    super.initState();
    _festivalFuture = Api().fetchFestival();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(
          "Festival",
          style: AppFonts.textTheme.titleLarge,
        ),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg,size: 22),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [
              AppColors.sky,
              AppColors.lightWhiteBg,
              AppColors.gray
            ]
          )
        ),
        
        child: FutureBuilder<FestivalModal>(
          future: _festivalFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.festivalDataList.isEmpty) {
              return Center(child: Text('No festival data found'));
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: snapshot.data!.festivalDataList.map((festivalData) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildBannerFestival(festivalData),
                      if (festivalData.festivalList.isNotEmpty)
                      FestivalProShowScreen(festivaldata: festivalData.festivalList),
                    ],
                  );
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildBannerFestival(FestivalDataList festivalData) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6,vertical: 6),
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Image.network(
        '${Constants().apiUrl}${festivalData.festivalBannerImg}',
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return SizedBox(
              height: 180,
              width: double.infinity,
              child: Icon(
                Icons.image,
                size: 20,
                color: Colors.grey,
              ));
        },
      ),
    );
  }
}
