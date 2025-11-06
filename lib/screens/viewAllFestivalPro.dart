import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/material.dart';

import '../constant/constant.dart';
import '../models/festival_modal.dart';
import '../utils/api.dart';
import '../widgets/productCardItem2All/pro_item2FestivalPro.dart';

class Viewallfestivalpro extends StatefulWidget {
  const Viewallfestivalpro({super.key});

  @override
  State<Viewallfestivalpro> createState() => _ViewallfestivalproState();
}

class _ViewallfestivalproState extends State<Viewallfestivalpro> {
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
          'Festival Product',
          style: TextStyle(color: AppColors.lightWhiteBg, fontSize: 18),
        ),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
      ),
      body: FutureBuilder<FestivalModal>(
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

          // Extract the list of products from the festival data
          final List<FestivalList> festivalLists = snapshot.data!.festivalDataList
              .expand((festivalData) => festivalData.festivalList)
              .toList();

          return GridView.builder(
            padding: EdgeInsets.all(8.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
            ),
            itemCount: festivalLists.length,
            itemBuilder: (context, index) {
              final festival = festivalLists[index];
              return Container(
                color: Colors.grey[200],
                child: FestivalProduct2item(
                  product: festival, // Adjust this if needed
                  constants: Constants(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
