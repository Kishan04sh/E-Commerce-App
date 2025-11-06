import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/widgets/Servies/servies_Details.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/models/MailServiceModal.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constant/constant.dart';
import '../../utils/api.dart';

class Mainservicecon extends StatefulWidget {
  @override
  _MainserviceconState createState() => _MainserviceconState();
}

class _MainserviceconState extends State<Mainservicecon> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: FutureBuilder<MainServiceResponse>(
        future: Api().getMainServiceData(), // Fetch data from the API
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.active) {
            return Center(child:Text('.....loading data...... ')); // Loading state
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}')); // Error state
          } else if (!snapshot.hasData || snapshot.data == null) {
            return Center(child: Text('No Main Services available')); // No data state
          } else if (snapshot.hasData) {
            final response = snapshot.data!;

            return Container(
              margin: EdgeInsets.all(10),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Services',
                      style: GoogleFonts.labrada(
                        fontSize: 20, // Size of the text
                        fontWeight: FontWeight.bold, // Bold text
                        color: AppColors.myThemeColor[900], // Text color
                        letterSpacing: 1.5, // Spacing between letters
                        //decoration: TextDecoration.underline, // Underline decoration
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
                    physics: NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    crossAxisCount: 5,
                    mainAxisSpacing: 20,
                    children: List.generate(
                      response.mainServiceDataList.length,
                          (index) {
                        final service = response.mainServiceDataList[index];
                        // print('service ${service.mainServiceId}');
                        return ServiceItem(
                          Name: service.name,
                          Img: service.image,
                          id: service.mainServiceId,
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 5,),

                ],
              ),
            );
          } else {
            return Center(child: Text('No categories found'));
          }
        },
      ),
    );
  }
}

class ServiceItem extends StatelessWidget {
  final String Name;
  final String Img;
  final String id;

  const ServiceItem({
    required this.Name,
    required this.Img,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServicesDetails(
              serviceName: Name,
              serviceImage: '${Constants().apiUrl}$Img',
              serviceId: id,
            ),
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
                  color: AppColors.myThemeColor[50]!,
                  width: 1,
                ),
              ),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 24, // Reduced the radius
                child: Image.network(
                  '${Constants().apiUrl}$Img',
                  width: 35, // Reduced the width
                  height: 35, // Reduced the height
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.image,
                      size: 25,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: 3),

            Flexible(
              child: Text(
                Name,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center, // Center align text
                style: GoogleFonts.labrada(fontSize: 10,fontWeight: FontWeight.w600), // Reduced the font size
              ),
            ),
          ],
        ),
      ),
    );
  }
}
