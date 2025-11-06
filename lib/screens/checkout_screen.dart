/*

import 'package:ecommerce/widgets/payment_options.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String formattedDateTime = '${_formatTime(now)} ${_formatDate(now)}';

    return Scaffold(
      appBar: AppBar(
        title: Text("Checkout"),
      ),
      body: Container(
        color: Colors.grey[200], // Set the background color of the screen to grey
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.blue,size: 35,), // Address icon
                      SizedBox(width: 8),
                      Text(
                        '123 Main Street, City, Country', // Replace with your address value
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.blue,size: 35,), // Time icon
                      SizedBox(width: 8),
                      Text(
                        formattedDateTime, // Display current date and time
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      color: Colors.white,
                      child: Text(''),
                    ),
                    SizedBox(height: 20),
                    PaymentOptions(),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Handle payment logic
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('Proceed to Pay', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),



          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    return DateFormat.jm().format(dateTime); // Format time as '6:00 PM'
  }

  String _formatDate(DateTime dateTime) {
    return DateFormat.EEEE().add_MMMd().format(dateTime); // Format date as 'Wednesday 20'
  }
}
*/

import 'package:ecommerce/widgets/payment_options.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../APPFont/appFont.dart';
import '../Colors/app_colors.dart';
import '../widgets/address/addressForm.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('CheckOut', style: AppFonts.textTheme.titleLarge),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg,size: 22),
      ),

      body: Container(
        color: Colors.grey[50],
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
              child: Text('Select a delivery address',style: AppFonts.textTheme.displaySmall,),
            ),

            Container(
             margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.white, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 4,
                    offset: Offset(0, 2), // Shadow position
                  ),
                ],
              ),
              child: Column(
                children: [
                  ListTile(
                    title: Text('Sahil sir'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('T-09, 3rd Floor Haware Centurian'),
                        Text('Sec-19A, Seawoods'),
                        Text('NAVI MUMBAI, MAHARASHTRA, 400706'),
                        Text('India'),
                        Text('Phone number: 7738971591'),
                      ],
                    ),
                  ),

                  SizedBox(height: 5),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 0),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> PaymentPage()));
                      },
                      child: Text('Deliver to this address',
                        style: GoogleFonts.labrada(color: AppColors.lightWhiteBg,fontSize: 14),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.myThemeColor,
                        minimumSize: Size(double.infinity, 38),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 1),
                    child: ElevatedButton(
                      onPressed: () {
                        //Navigator.push(context,MaterialPageRoute(builder: (context)=>AddressForm()));
                      },
                      child: Text('Edit Address',style: GoogleFonts.labrada(color: Colors.black,
                          fontSize: 14,fontWeight: FontWeight.w500),),
                          style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lightWhiteBg,
                        minimumSize: Size(double.infinity,30),
                      ),
                    ),
                  ),
                ],
              ),
            ),

           _buildAddAddress(
               title: 'Add a New Address',
               icon: Icons.add,
               onTap: (){
                // Navigator.push(context,MaterialPageRoute(builder: (context)=>AddressForm()));

               },
           ),


          ],
        ),
      ),
    );
  }
}


Widget _buildAddAddress(
    {required String title,
      required IconData icon,
      required Function onTap}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.white, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 2,
          blurRadius: 4,
          offset: Offset(0, 2), // Shadow position
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: ListTile(
        leading: Icon(icon, color: AppColors.myThemeColor),
        title: Text(title, style: AppFonts.textTheme.titleMedium),
        trailing: Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () => onTap(),
      ),
    ),
  );
}