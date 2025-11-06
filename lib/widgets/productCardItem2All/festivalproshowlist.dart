import 'package:ecommerce/models/festival_modal.dart';
import 'package:ecommerce/widgets/productCardItem2All/pro_item2FestivalPro.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Colors/app_colors.dart';
import '../../constant/constant.dart';
import '../../screens/viewAllFestivalPro.dart';

class FestivalProShowScreen extends StatelessWidget {
  final List<FestivalList> festivaldata;
  const FestivalProShowScreen({super.key, required this.festivaldata});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          margin: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: AppColors.lightWhiteBg,),
          height: 495,
          child: GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
            ),
            itemCount: festivaldata.length,
            itemBuilder: (context, index) {
              final festival = festivaldata[index];
              return Container(
                child: FestivalProduct2item(
                  product: festival, // Adjust this if needed
                  constants: Constants(),
                ),
              );
            },
          ),

        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder:
                      (context)=> Viewallfestivalpro()));
                },
                child: Text(
                  "See all offers", style: GoogleFonts.labrada(fontSize: 15,
                    color: AppColors.blue,
                    fontWeight: FontWeight.w400),
                ),
              ),
            ],
          ),
        ),


      ],
    );
  }
}
