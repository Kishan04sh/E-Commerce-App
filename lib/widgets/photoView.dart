import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import '../Colors/app_colors.dart';

class ZoomableImagePage extends StatefulWidget {
  final List<String> imageUrls;
  final int initialIndex;

  ZoomableImagePage({required this.imageUrls, this.initialIndex = 0});

  @override
  _ZoomableImagePageState createState() => _ZoomableImagePageState();
}

class _ZoomableImagePageState extends State<ZoomableImagePage> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.imageUrls.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.myThemeColor,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Center(child: Text('No images available')),
      );
    }


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [

          ///////////////////////////////////////////////////
          Expanded(
            child: PhotoView(
              backgroundDecoration: BoxDecoration(
                color: Colors.white,
              ),
              imageProvider: NetworkImage(widget.imageUrls[currentIndex]),
              loadingBuilder: (context, event) => Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),

          //////////////////////////////////////////////
          Container(
            margin: EdgeInsets.symmetric(horizontal:0,vertical: 5),
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.white60,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),

            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.imageUrls.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: currentIndex == index
                              ? AppColors.myThemeColor[500]!
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Image.network(
                        widget.imageUrls[index],
                        width: 60,
                        height: 80,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                        errorBuilder: (context,error, stackTrace){
                          return SizedBox(
                            height: 80,
                            child: Icon(
                              Icons.image,
                              color: Colors.grey,
                                size: 25,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
