

import 'dart:ui';

import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/screens/MainPage/wishlist_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../utils/SharedPreferencesManager.dart';
import '../../widgets/UpdateProfile.dart';
import '../../widgets/address/addressScreen.dart';
import 'order_screen.dart';

class AccountScreen extends StatefulWidget {
  @override
  _AccountScreenState createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late SharedPreferencesManager prefsManager;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String userName = 'Guest';
  String userEmail = 'guest@example.com';
  String? userProfileImage;
  String? mobile;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

////////////////////////////////////////////// get profile details
  Future<void> _loadUserInfo() async {
    final user = _auth.currentUser;
    if (user != null) {
      setState(() {
        userName = user.displayName ?? 'No Name';
        userEmail = user.email ?? 'No Email';
        userProfileImage = user.photoURL;
        mobile = user.phoneNumber; // Store phone number as String
        print('Mobile: $mobile');
      });
    }
  }

/////////////////////////////////////////////////////// address

  String getAvatarUrl(String userName) {
    return 'https://avatar.iran.liara.run/public/boy?username=[$userName]';
  }

//////////////////////////////////////////////////// profile screen
  Widget _buildProfileSection() {
    return Container(
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   border: Border.all(color: Colors.white, width: 2),
      //   boxShadow: [
      //     BoxShadow(
      //       color: Colors.grey.withOpacity(0.2),
      //       spreadRadius: 2,
      //       blurRadius: 4,
      //       offset: Offset(0, 2), // Shadow position
      //     ),
      //   ],
      // ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            userProfileImage != null
                ? CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(userProfileImage!),
                  )
                : CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    backgroundImage: NetworkImage(getAvatarUrl(userName)),
                    onBackgroundImageError: (exception, stackTrace) {
                      print('Failed to load image: $exception');
                    },
                    child: Icon(
                      Icons.person,
                      size: 30,
                      color: Colors.transparent,
                    ),
                  ),

            SizedBox(height: 10),

            Text(
              userName,
              style: AppFonts.textTheme.headlineMedium,
            ),

            SizedBox(height: 5),

            Text(
              userEmail,
              style: AppFonts.textTheme.labelSmall,
            ),

            SizedBox(height: 5),

            if (mobile != null)
              Text('$mobile', style: AppFonts.textTheme.labelMedium),
          ],
        ),
      ),
    );
  }

  /*Widget _buildAccountOption(
      {required String title,
      required IconData icon,
      required Function onTap}) {
    return Container(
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
        padding: const EdgeInsets.all(5.0),
        child: ListTile(
          leading: Icon(icon, color: AppColors.blue),
          title: Text(title, style: AppFonts.textTheme.titleMedium),
          trailing: Icon(Icons.arrow_forward_ios, size: 14),
          onTap: () => onTap(),
        ),
      ),
    );
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            SizedBox(height: 50,),

            _buildProfileSection(),

            SizedBox(height: 5),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildEveleted(onTab: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateProfile()));
                  }, name: 'Update Profile'),

                  SizedBox(width: 12,),

                  _buildEveleted(onTab: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>Addressscreen()));
                  }, name: 'Address'),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildEveleted(onTab: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderScreen()));
                  }, name: 'Order History'),

                  SizedBox(width: 12,),

                  _buildEveleted(onTab: (){
                    Navigator.push(context, MaterialPageRoute(
                        builder: (context) => WishlistScreen(showAppBar: true,)));
                  }, name: 'Wishlist'),
                ],
              ),
            ),


/*

            _buildAccountOption(
              title: 'Update Profile',
              icon: Icons.edit,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateProfile()));
              },
            ),

            _buildAccountOption(
              title: 'Add Address',
              icon: Icons.add_location_alt,
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context)=>AddressForm()));
              },
            ),

            _buildAccountOption(
              title: 'Order History',
              icon: Icons.history,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderScreen()));
              },
            ),

            _buildAccountOption(
              title: 'Wishlist',
              icon: Icons.favorite_border,
              onTap: () {
                print('Wishlist');
                Navigator.push(context, MaterialPageRoute(
                    builder: (context) => WishlistScreen(showAppBar: true,)));
              },
            ),
*/


            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

Widget _buildEveleted({required VoidCallback onTab, required String name}) {
  return Expanded(
    child: ElevatedButton(
      onPressed: onTab,
      child: Text(
        name,
        style: AppFonts.textTheme.labelSmall,
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: BorderSide(color: Colors.grey.shade400,width: 1)
        )
      ),
    ),
  );
}