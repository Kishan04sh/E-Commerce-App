import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/category_model.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:ecommerce/widgets/productCardItem2All/category_rectangular_layout.dart';
import 'package:flutter/material.dart';


class CategoriesScreen extends StatelessWidget {
    final Api api = Api();
    final Constants constants = Constants();

  @override
  Widget build(BuildContext context) {
    // Your categories screen UI implementation goes here
    return FutureBuilder<List<CategoryModel>>(
      future: api.fetchCategories(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error fetching categories'));
        } else if (snapshot.hasData) {
          return Container(
            height: double.infinity,
            width: double.infinity,
            // color: AppColors.sky,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.sky,
                  Colors.white,
                  AppColors.sky,
                  AppColors.lightWhiteBg,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 2),
              child: GridView.count(
                scrollDirection: Axis.vertical,
                crossAxisCount: 2,
                childAspectRatio: 1,
                mainAxisSpacing: 0,
                children: snapshot.data!.map((category) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                    child: CategoryRectangular(
                      key: Key(category.categoryName),
                      name: category.categoryName,
                      iconAsset:'${constants.apiUrl}${category.imageUrl}',
                      categoryId: category.categoryId,
                    ),
                  );
                }).toList(),
              ),
            ),
          );
        } else {
          return Center(child: Text('No categories found'));
        }
      },
    );
  }
}








