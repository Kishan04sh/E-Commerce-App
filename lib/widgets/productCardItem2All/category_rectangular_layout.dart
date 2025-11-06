/*
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/screens/category_detail_screen.dart';
import 'package:flutter/material.dart';

class CategoryRectangular extends StatelessWidget {
  final Key? key;
  final String name;
  final String iconAsset;
  final String categoryId;

  const CategoryRectangular(
      {this.key,
      required this.name,
      required this.iconAsset,
      required this.categoryId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
     onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryDetailScreen(name: name,categoryId: categoryId,),
          ),
        );
      },

      child: Container(
        */
/*margin: EdgeInsets.only(right: 7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [AppColors.myThemeColor[200]!, AppColors.myThemeColor[800]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),*//*


        margin: EdgeInsets.only(right: 7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: RadialGradient(
            colors: [AppColors.myThemeColor[200]!, AppColors.myThemeColor[400]!], // Replace with your gradient colors
            center: Alignment.center,
            radius: 0.5,
          ),
        ),


        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(5),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 30,
                child: Image.network(
                  iconAsset,
                  width: 40,
                  height: 40,
                ),
              ),
            ),

            SizedBox(width: 10),

            Expanded(
              child: Text(
                name,
                style: AppFonts.textTheme.labelSmall,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/screens/category_detail_screen.dart';

class CategoryRectangular extends StatelessWidget {
  final Key? key;
  final String name;
  final String iconAsset;
  final String categoryId;

  const CategoryRectangular({
    this.key,
    required this.name,
    required this.iconAsset,
    required this.categoryId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryDetailScreen(
              name: name,
              categoryId: categoryId,
            ),
          ),
        );
      },
      child: Container(
        width: 120, // Width of the container
        margin: EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.gray,width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: Stack(
          alignment: Alignment.topCenter,
          children: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
                  child: Text(
                    name,
                    style: AppFonts.textTheme.labelSmall,
                    textAlign: TextAlign.center,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                SizedBox(height: 120), // Add spacing to accommodate the overlap
              ],
            ),

            Positioned(
              bottom: -65,
              child: CircleAvatar(
                radius: 80,
                backgroundColor: AppColors.lightred,
              ),
            ),

            Container(
              margin: EdgeInsets.only(top: 25),
              child: Image.network(
                iconAsset,
                width: 100,
                height: 150,
               // fit: BoxFit.cover,
                errorBuilder: (context,error,staceTrace){
                  return Icon(
                      Icons.image,
                    size: 25,
                    color: Colors.grey,
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
