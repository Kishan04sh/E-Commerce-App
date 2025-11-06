
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/screens/about_screen.dart';
import 'package:ecommerce/screens/MainPage/account_screen.dart';
import 'package:ecommerce/screens/privacy_screen.dart';
import 'package:ecommerce/widgets/drawerPage/ListTileWithShadow.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:share_plus/share_plus.dart';
import '../../screens/Login Steup page/sign_in_screen.dart';
import '../../utils/SharedPreferencesManager.dart';

class DrawerMenu extends StatefulWidget {
  @override
  State<DrawerMenu> createState() => _DrawerMenuState();
}

class _DrawerMenuState extends State<DrawerMenu> {
  late SharedPreferencesManager prefsManager;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String userName = 'Guest';
  String? mobile;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
    _loadUserInfo();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
  }

///////////////////////////////////////////// using share app

  void shareApp() {
    Share.share('https://ecommercebtc.mypremises.in');
  }

///////////////////////////////////////////////////// logout page
  Future<void> _signOutFromGoogle() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
    await prefsManager.setLoggedIn(false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => SignInScreen()),
    );
  }

  Future<void> _loadUserInfo() async {
    final user = _auth.currentUser;
    if (user != null) {
      setState(() {
        userName = user.displayName ?? 'No Name';
        print('$userName');
        mobile = user.phoneNumber; // Store phone number as String
        print('Mobile: $mobile');
      });
    }
  }


////////////////////////////////////////////////////////////////main
  @override
  Widget build(BuildContext context) {

    String getAvatarUrl(String userName) {
      return 'https://avatar.iran.liara.run/public/boy?username=[$userName]';
    }

    return Drawer(
      backgroundColor: Colors.grey[100],
      child: ListView(
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: AppColors.lightred,
            ),
            child: Row(
              children: <Widget>[

                CircleAvatar(
                  radius: 30,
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

                SizedBox(width: 10),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      '$userName',
                      style: AppFonts.textTheme.displaySmall,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),

                  ],
                ),
              ],
            ),
          ),

          ListTileWithShadow(
            leading: Icon(
              Icons.person,
              size: 20,
            ),
            title: Text('Profile',style: AppFonts.textTheme.titleMedium,),
            onTap: () {
               Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AccountScreen(),
                ),
              );
            },
          ),

          ListTileWithShadow(
              leading: Icon(
                Icons.email,
                size: 20,
              ),
              title: Text('Content Support',style: AppFonts.textTheme.titleMedium,),
            onTap: (){

            },
          ),

          ListTileWithShadow(
            leading: Icon(
              Icons.share,
              size: 20,
            ),
            title: Text('Share App',style: AppFonts.textTheme.titleMedium,),
            onTap: () {
              shareApp();
              Navigator.pop(context);
            },
          ),

          ListTileWithShadow(
            leading: Icon(
              Icons.privacy_tip,
              size: 20,
            ),
            title: Text('Privacy',style: AppFonts.textTheme.titleMedium,),
            onTap: () {
              // Add navigation functionality here
               Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Privacy(),
                ),
              );
            },
          ),

          ListTileWithShadow(
            leading: Icon(
              Icons.info,
              size: 20,
            ),
            title: Text('About',style: AppFonts.textTheme.titleMedium,),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => About(),
                ),
              );
            },
          ),

          ListTileWithShadow(
            leading: Icon(
              Icons.logout,
              size: 20,
            ),
            title: Text('Sign Out', style: AppFonts.textTheme.titleMedium,),
            onTap: () => _signOutFromGoogle(),
          ),

          SizedBox(height: 90,),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(
                '• Privacy Policy ',
                style: GoogleFonts.labrada(fontSize: 9, color: Colors.blueAccent),
              ),

              SizedBox(width: 5,),

              Text(
                '• Terms & Conditions ',
                style: GoogleFonts.labrada(fontSize: 9, color: Colors.blueAccent),
              ),

              SizedBox(width: 5,),

              Text(
                '• Refund Policy ',
                style: GoogleFonts.labrada(fontSize: 9, color: Colors.blueAccent),
              ),

              SizedBox(width: 5,),

            ],
          ),


        ],
      ),
    );
  }
}
