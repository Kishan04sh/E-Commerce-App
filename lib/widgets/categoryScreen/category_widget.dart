import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/category_model.dart';
import 'package:ecommerce/screens/category_detail_screen.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Colors/app_colors.dart';

class CategoryContainer extends StatelessWidget {
  final Api api = Api();
  final Constants constants = Constants();

   @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CategoryModel>>(
      future: api.fetchCategories(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error fetching categories'));
        } else if (snapshot.hasData) {
          List<CategoryModel> categories = snapshot.data!;
          int itemCount = categories.length > 12 ? 12 : categories.length;

          return Container(
            margin: EdgeInsets.all(10),
            child: Column(
              children: [

                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Text(
                    'Category',
                    style: GoogleFonts.labrada(
                      fontSize: 20, // Size of the text
                      fontWeight: FontWeight.w500, // Bold text
                      color: AppColors.myThemeColor[900], // Text color
                      letterSpacing: 1.5, // Spacing between letters
                      shadows: [
                        Shadow(
                          offset: Offset(2.0, 2.0),
                          blurRadius: 3.0,
                          color: Colors.grey.withOpacity(0.5),
                        ),
                      ], // Shadow effect
                    ),
                  ),
                ),

                GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(), // Disable scrolling
                  scrollDirection: Axis.vertical,
                  crossAxisCount: 4,
                  children: List.generate(itemCount, (index) {
                    CategoryModel category = categories[index];
                    return Category(
                      key: Key(category.categoryName),
                      name: category.categoryName,
                      iconAsset: '${constants.apiUrl}${category.imageUrl}',
                      categoryId: category.categoryId,
                    );
                  }),
                ),

                SizedBox(height: 5,),

              ],
            ),
          );
        } else {
          return Center(child: Text('No categories found'));
        }
      },
    );
  }
}


class Category extends StatelessWidget {
  final Key? key;
  final String name;
  final String iconAsset;
  final String categoryId;

  const Category({this.key, required this.name, required this.iconAsset, required this.categoryId}) : super(key: key);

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
        margin: EdgeInsets.only(right: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.grey,
                  width: 1,
                ),
              ),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 28,
                child: Image.network(
                  iconAsset,
                  width: 40,
                  height: 40,
                  errorBuilder: (context, error, stackTrace){
                    return Icon(
                      Icons.error,
                      color: Colors.red,
                      size: 25,
                    );
                  },
                  
                ),
              ),
            ),

            SizedBox(height: 3),

            Text(name,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.textTheme.labelSmall
            ),

          ],
        ),
      ),
    );
  }
}
