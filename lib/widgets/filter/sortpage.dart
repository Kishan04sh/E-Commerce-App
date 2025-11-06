
import 'package:flutter/material.dart';

class Sortpage extends StatefulWidget {
  final String currentSortOption;

  const Sortpage({super.key, required this.currentSortOption});

  @override
  State<Sortpage> createState() => _SortpageState();
}

class _SortpageState extends State<Sortpage> {
  String? _selectedSortOption;

  final List<String> _sortOptions = [
    'Price: High to Low',
    'Price: Low to High',
    // 'Newest First',
    // 'Oldest First',
  ];

  @override
  void initState() {
    super.initState();
    _selectedSortOption = widget.currentSortOption;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Sort Options',
          style: TextStyle(
            fontSize: 15,
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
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

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Divider(thickness: 1, color: Colors.grey[300]),

            Expanded(
              child: ListView(
                padding: EdgeInsets.all(8.0),
                children: _sortOptions.map((option) {
                  return RadioListTile<String>(
                    title: Text(option,style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: Colors.black87),),
                    value: option,
                    groupValue: _selectedSortOption,
                    onChanged: (String? value) {
                      setState(() {
                        _selectedSortOption = value!;
                      });
                    },
                  );
                }).toList(),
              ),
            ),

            Divider(thickness: 1, color: Colors.grey[400]),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black87, backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      _selectedSortOption = null; // Clear the selection
                    });
                  },
                  child: Text(
                    'Clear Filter',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),

                SizedBox(width: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black87, backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context, _selectedSortOption);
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
          ],
        ),
      ),
    );
  }
}
