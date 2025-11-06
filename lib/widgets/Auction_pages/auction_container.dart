
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/material.dart';

class AuctionContainer extends StatelessWidget {
  final String imageUrl;
  final String textContent;

  const AuctionContainer({
    Key? key,
    required this.imageUrl,
    required this.textContent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 7,vertical: 3),
      height: 180,
      width: 180,
      decoration: BoxDecoration(
        color: AppColors.perpeal,
        borderRadius: BorderRadius.circular(8),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.myThemeColor[50]!,   // Start with a deep purple
               AppColors.gray,      // Blend into pink
              AppColors.lightred,  // Transition to light red
              AppColors.lightpink, // End with a soft light pink
            ],
            stops: [0.1, 0.3, 0.6, 1.0],
          )

      ),
      child: Stack(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5), // Half of the container's width/height
              child: Container(
                height: 150,
                width: 150,
                color: Colors.transparent, // Transparent container for the image and text
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Image.network(
                      imageUrl, // Use the imageUrl passed from outside
                      height: 150,
                      width: 150,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 65,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5), // Make the text container round
                        child: Container(
                          width: 100,
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          color: Colors.white.withOpacity(0.5),
                          alignment: Alignment.center,
                          child: Text(
                            textContent, // Use the textContent passed from outside
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
