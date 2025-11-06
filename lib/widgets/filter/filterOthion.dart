/*

import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../models/sub_category.dart';
import '../../utils/api.dart';

class FilterPageO extends StatefulWidget {
  const FilterPageO({super.key});

  @override
  State<FilterPageO> createState() => _FilterPageOState();
}

class _FilterPageOState extends State<FilterPageO> {
  String? _selectedCategoryId;
  String? _selectedSubCategoryId;
  List<CategoryModel> _categories = [];
  List<SubCategory> _subCategories = [];
  Map<String, List<String>> _selectedAttributes = {};
  final Api api = Api();

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    try {
      List<CategoryModel> categories = await api.fetchCategories();
      setState(() {
        _categories = categories;
        if (_categories.isNotEmpty) {
          _selectedCategoryId = _categories[0].categoryId;
          _fetchSubCategories(); // Load subcategories immediately
        }
      });
    } catch (e) {
      print('Error fetching categories: $e');
    }
  }

  Future<void> _fetchSubCategories() async {
    if (_selectedCategoryId == null) {
      return;
    }
    try {
      List<SubCategory> subcategories = await api.AfetchSubCategories([_selectedCategoryId!]);
      setState(() {
        _subCategories = subcategories;
        if (_subCategories.isNotEmpty) {
          _selectedSubCategoryId = _subCategories[0].subCategoryId;
          _updateAttributes();
        }
      });
    } catch (e) {
      print('Error fetching subcategories: $e');
    }
  }

  Future<void> _updateAttributes() async {
    if (_selectedSubCategoryId == null) {
      return;
    }
    final selectedSubCategory = _subCategories.firstWhere((sub) => sub.subCategoryId == _selectedSubCategoryId);
    setState(() {
      _selectedAttributes = {};
      for (var attr in selectedSubCategory.attrs) {
        _selectedAttributes[attr.attrId] = [];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'FILTERS',
          style: TextStyle(fontSize: 16, color: Colors.black54, fontWeight: FontWeight.w500),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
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
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //SizedBox(height: 16.0),
            Text(
              'Select Category:',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black54),
            ),

            SizedBox(height: 4.0),

            _buildDropdown<String?>(
              value: _selectedCategoryId,
              items: _categories.map((category) => DropdownMenuItem<String?>(
                value: category.categoryId,
                child: Text(category.categoryName, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
              )).toList(),
              hint: 'Select a category',
              onChanged: (newValue) {
                setState(() {
                  _selectedCategoryId = newValue;
                  _selectedSubCategoryId = null; // Reset subcategory
                  _fetchSubCategories();
                });
              },
            ),

            SizedBox(height: 4.0),

            Text(
              'Subcategories:',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black54),
            ),

            SizedBox(height: 4.0),

            _buildDropdown<String?>(
              value: _selectedSubCategoryId,
              items: _subCategories.map((subCategory) => DropdownMenuItem<String?>(
                value: subCategory.subCategoryId,
                child: Text(subCategory.subCategoryName, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
              )).toList(),
              hint: 'Select a subcategory',
              onChanged: (newValue) {
                setState(() {
                  _selectedSubCategoryId = newValue;
                  _updateAttributes();
                });
              },
            ),

            SizedBox(height: 4.0),

            Text(
              'Attributes:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
            ),

            SizedBox(height: 8.0),

            Expanded(
              child: ListView(
                children: _selectedAttributes.entries.map((entry) {
                  final attrId = entry.key;
                  final selectedValues = entry.value;
                  final attribute = _subCategories
                      .expand((sub) => sub.attrs)
                      .firstWhere((attr) => attr.attrId == attrId);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        attribute.attrName,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,color: Colors.black54),
                      ),
                      ...attribute.attrValues.map((attrValue) {
                        return CheckboxListTile(
                          title: Text(attrValue.valName,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                          value: selectedValues.contains(attrValue.attrValId),
                          onChanged: (bool? checked) {
                            setState(() {
                              if (checked == true) {
                                selectedValues.add(attrValue.attrValId);
                              } else {
                                selectedValues.remove(attrValue.attrValId);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ],
                  );
                }).toList(),
              ),
            ),

            Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black87, backgroundColor: Colors.white, // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    elevation: 1,
                  ),
                  onPressed: () {
                    setState(() {
                      _selectedCategoryId = null;
                      _selectedSubCategoryId = null;
                      _selectedAttributes = {};
                      _fetchCategories(); // Reset filters and refetch categories
                    });
                  },
                  child: Text(
                    'Clear Filters',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black87, backgroundColor: Colors.white, // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    elevation: 1,
                  ),
                  onPressed: () {
                    //Navigator.pop(context, _selectedAttributes);
                    Navigator.pop(context, {
                      'categoryId': _selectedCategoryId,
                      'subCategoryId': _selectedSubCategoryId,
                      'attributes': _selectedAttributes,
                    });
                  },
                  child: Text(
                    'Done',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.0),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required String hint,
    required ValueChanged<T?> onChanged,
  }) {
    return Container(
      height: 53,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        // border: Border.all(
        //   color: Colors.black87, // Border color
        //   width: 1, // Border width
        // ),
      ),
      child: DropdownButtonFormField<T>(
        value: value,
        items: items,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: OutlineInputBorder(), // Remove default border
          hintText: hint,

        ),
        isExpanded: true,
      ),
    );

  }
}
*/


import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../models/sub_category.dart';
import '../../utils/api.dart';

class FilterPageO extends StatefulWidget {
  final Map<String, bool> initialFilters;

  const FilterPageO({super.key, required this.initialFilters});

  @override
  State<FilterPageO> createState() => _FilterPageOState();
}

class _FilterPageOState extends State<FilterPageO> {
  Map<String, bool> _categoryFilters = {};
  Map<String, bool> _subCategoryFilters = {};
  Map<String, bool> _attributeFilters = {};
  List<SubCategory> _subCategories = [];
  List<Attribute> _attributes = [];
  int _selectedIndex = 0;
  final Api api = Api();
  String? _selectedCategoryId;
  String? _selectedSubCategoryId;

  @override
  void initState() {
    super.initState();
    _categoryFilters = Map.from(widget.initialFilters);
  }

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _fetchSubCategories(String categoryId) async {
    try {
      final subCategories = await api.AfetchSubCategories([categoryId]);
      setState(() {
        _subCategories = subCategories;
        _selectedCategoryId = categoryId;
        _subCategoryFilters.clear();
        _attributes.clear();
        _attributeFilters.clear();
        _selectedSubCategoryId = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load subcategories: $e')),
      );
    }
  }

  Future<void> _fetchAttributes(String subCategoryId) async {
    try {
      final selectedSubCategory = _subCategories.firstWhere(
              (subCategory) => subCategory.subCategoryId == subCategoryId);
      setState(() {
        _attributes = selectedSubCategory.attrs;
        _selectedSubCategoryId = subCategoryId;
        _attributeFilters.clear();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load attributes: $e')),
      );
    }
  }

  void _onCategorySelected(String categoryId, bool isSelected) {
    setState(() {
      _categoryFilters[categoryId] = isSelected;
      if (isSelected) {
        _fetchSubCategories(categoryId);
      } else {
        _subCategoryFilters.clear();
        _subCategories.clear();
        _attributeFilters.clear();
        _attributes.clear();
        _selectedCategoryId = null;
      }
    });
  }

  void _onSubCategorySelected(String subCategoryId, bool isSelected) {
    setState(() {
      _subCategoryFilters[subCategoryId] = isSelected;
      if (isSelected) {
        _fetchAttributes(subCategoryId);
      } else {
        _attributes.clear();
        _attributeFilters.clear();
        _selectedSubCategoryId = null;
      }
    });
  }

  void _onDone() {
    Navigator.pop(
      context,
      {
        'categoryFilters': _categoryFilters,
        'subCategoryFilters': _subCategoryFilters,
        'attributeFilters': _attributeFilters,
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'FILTERS',
          style: TextStyle(
              fontSize: 16, color: Colors.black54, fontWeight: FontWeight.w500),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.black54),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [

          Divider(),

          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: 102,
                  child: Column(
                    children: [
                      ListTile(
                        title: Text('Category',
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500)),
                        onTap: () => _onTabSelected(0),
                        selected: _selectedIndex == 0,
                        selectedTileColor: Colors.blueGrey.shade100,
                      ),

                      ListTile(
                        title: Text('Subcategory',
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500)),
                        onTap: () => _onTabSelected(1),
                        selected: _selectedIndex == 1,
                        selectedTileColor: Colors.blueGrey.shade100,
                      ),

                      ListTile(
                        title: Text('Attributes',
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500)),
                        onTap: () => _onTabSelected(2),
                        selected: _selectedIndex == 2,
                        selectedTileColor: Colors.blueGrey.shade100,
                      ),
                    ],
                  ),
                ),


                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: <Widget>[

                      /////////////////////////////////////////////////category
                      FutureBuilder<List<CategoryModel>>(
                        future: api.fetchCategories(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else if (snapshot.hasError) {
                            return Center(child: Text('Error fetching categories'));
                          } else if (snapshot.hasData) {
                            List<CategoryModel> categories = snapshot.data!;
                            return ListView.builder(
                              itemCount: categories.length,
                              itemBuilder: (context, index) {
                                CategoryModel category = categories[index];
                                return CheckboxListTile(
                                  title: Text(
                                    category.categoryName,
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  value: _categoryFilters[category.categoryId] ?? false,
                                  onChanged: (bool? value) {
                                    if (value != null) {
                                      _onCategorySelected(category.categoryId, value);
                                    }
                                  },
                                );
                              },
                            );
                          } else {
                            return Center(child: Text('No categories available'));
                          }
                        },
                      ),

                      //////////////////////////////////////////////subcategory
                      _selectedCategoryId != null
                          ? ListView.builder(
                        itemCount: _subCategories.length,
                        itemBuilder: (context, index) {
                          SubCategory subCategory = _subCategories[index];
                          return CheckboxListTile(
                            title: Text(
                              subCategory.subCategoryName,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            value: _subCategoryFilters[subCategory.subCategoryId] ?? false,
                            onChanged: (bool? value) {
                              if (value != null) {
                                _onSubCategorySelected(subCategory.subCategoryId, value);
                              }
                            },
                          );
                        },
                      )

                          : Center(child: Text('Select a category f')),


                      ////////////////////////////////////////////////attribute
                      _selectedIndex == 2
                          ? ListView.builder(
                        itemCount: _attributes.length,
                        itemBuilder: (context, index) {
                          Attribute attribute = _attributes[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                attribute.attrName,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              ...attribute.attrValues.map((value) {
                                return ListTile(
                                  title: Text(
                                    value.valName,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  leading: Checkbox(
                                    value: _attributeFilters[value.attrValId] ?? false,
                                    onChanged: (bool? isChecked) {
                                      if (isChecked != null) {
                                        setState(() {
                                          _attributeFilters[value.attrValId] = isChecked;
                                        });
                                      }
                                    },
                                  ),
                                );
                              }).toList(),


                              Divider(),


                            ],
                          );
                        },
                      )

                          : Center(child: Text('Select a subcategory to view attributes')),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Divider(),


          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5)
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
                  onPressed: () {
                    setState(() {
                      _categoryFilters.clear();
                      _subCategoryFilters.clear();
                      _attributeFilters.clear();
                      _subCategories.clear();
                      _attributes.clear();
                      _selectedCategoryId = null;
                      _selectedSubCategoryId = null;
                    });
                  },
                  child: Text(
                    'Clear Filter',
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 12
                    ),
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
                  onPressed: _onDone,
                  child: Text(
                    'Done',
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 12
                    ),
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}


















/*

import 'package:flutter/material.dart';
import '../../models/category_model.dart';
import '../../utils/api.dart';

class FilterPageO extends StatefulWidget {
  final Map<String, bool> initialFilters;

  const FilterPageO({super.key, required this.initialFilters});

  @override
  State<FilterPageO> createState() => _FilterPageOState();
}

class _FilterPageOState extends State<FilterPageO> {
  Map<String, bool> _categoryFilters = {};
  int _selectedIndex = 0;
  final Api api = Api();

  @override
  void initState() {
    super.initState();
    // Initialize _categoryFilters with widget.initialFilters
    _categoryFilters = Map.from(widget.initialFilters);
  }

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onDone() {
    Navigator.pop(context, _categoryFilters);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'FILTERS',
          style: TextStyle(
              fontSize: 16, color: Colors.black54, fontWeight: FontWeight.w500),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.black54),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Divider(),
          Expanded(
            child: Row(
              children: [
                SizedBox(
                  width: 95,
                  child: Column(
                    children: [
                      ListTile(
                        title: Text('Category', style: TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500)),
                        onTap: () => _onTabSelected(0),
                        selected: _selectedIndex == 0,
                        selectedTileColor: Colors.blueGrey.shade100,
                      ),
                      ListTile(
                        title: Text('Sort', style: TextStyle(fontSize: 11, color: Colors.black87, fontWeight: FontWeight.w500)),
                        onTap: () => _onTabSelected(1),
                        selected: _selectedIndex == 1,
                        selectedTileColor: Colors.blueGrey.shade100,
                      ),
                      ListTile(
                        title: Text('Price', style: TextStyle(fontSize: 11, color: Colors.black87, fontWeight: FontWeight.w500)),
                        onTap: () => _onTabSelected(2),
                        selected: _selectedIndex == 2,
                        selectedTileColor: Colors.blueGrey.shade100,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: <Widget>[
                      FutureBuilder<List<CategoryModel>>(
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
                                Expanded(
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: categories.length,
                                    itemBuilder: (context, index) {
                                      CategoryModel category = categories[index];
                                      return CheckboxListTile(
                                        title: Text(
                                          category.categoryName,
                                          style: TextStyle(
                                            color: Colors.black87,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                        value: _categoryFilters[category.categoryId] ?? false,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            _categoryFilters[category.categoryId] = value!;
                                          });
                                          print('Category ${category.categoryName} '
                                              'selected: ${_categoryFilters[category.categoryId]}');
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return Center(child: Text('No categories available'));
                          }
                        },
                      ),
                      Text('Sort options go here'),
                      Text('Price filter options go here'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(),
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5)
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
                  onPressed: () {
                    setState(() {
                      _categoryFilters.clear();
                    });
                  },
                  child: Text(
                    'Clear Filter',
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 12
                    ),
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
                  onPressed: _onDone,
                  child: Text(
                    'Done',
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 12
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


*/
