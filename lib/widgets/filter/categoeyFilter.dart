
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../utils/api.dart';

class CategoryFilter extends StatefulWidget {
  final Map<String, bool> initialFilters;

  const CategoryFilter({super.key, required this.initialFilters});

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
  final Api api = Api();
  late Map<String, bool> selectedCategories;

  @override
  void initState() {
    super.initState();
    selectedCategories = Map.from(widget.initialFilters);
  }

  void _clearFilters() {
    setState(() {
      selectedCategories = {};
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'CATEGORY',
          style: AppFonts.textTheme.titleSmall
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

      body: FutureBuilder<List<CategoryModel>>(
        future: api.fetchCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error fetching categories'));
          } else if (snapshot.hasData) {
            List<CategoryModel> categories = snapshot.data!;

            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Divider(),

                Expanded(
                  child: ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      CategoryModel category = categories[index];
                      return CheckboxListTile(
                        title: Text(
                          category.categoryName,
                          style: AppFonts.textTheme.titleSmall
                        ),
                        value: selectedCategories[category.categoryId] ?? false,
                        onChanged: (bool? value) {
                          setState(() {
                            selectedCategories[category.categoryId] = value!;
                          });
                        },
                      );
                    },
                  ),
                ),

                Divider(),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: _clearFilters,
                        child: Text(
                          'Clear Filter',
                          style: AppFonts.textTheme.labelSmall
                        ),
                      ),

                      SizedBox(width: 20),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context, selectedCategories);
                        },
                        child: Text(
                          'Done',
                          style: AppFonts.textTheme.labelSmall
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else {
            return Center(child: Text('No categories available'));
          }
        },
      ),
    );
  }
}
