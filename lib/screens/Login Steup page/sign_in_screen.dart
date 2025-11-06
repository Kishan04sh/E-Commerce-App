
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/CustomUi/CustomButton.dart';
import 'package:ecommerce/screens/MainPage/main_screen.dart';
import 'package:ecommerce/screens/Login%20Steup%20page/otpverification_screen.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sign_in_button/sign_in_button.dart';
import '../../utils/SharedPreferencesManager.dart';

class SignInScreen extends StatefulWidget {
  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  // final TextEditingController _phoneNumberController = TextEditingController();
  String _verificationId = '';
  String completePhoneNumber = '';

  final Api api = Api();

  // late SharedPreferences userData;
  late SharedPreferencesManager prefsManager;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
    // checkLoggedIn();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
    checkLoggedIn();
  }

  Future<void> checkLoggedIn() async {
    final bool isLoggedIn = await prefsManager.isLoggedIn();
    if (isLoggedIn) {
      navigateToMainScreen();
    }
  }

  void navigateToMainScreen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MainScreen()),
    );
  }
  
////////////////////////////////////////////////////////////////////
  void _verifyPhoneNumber(String phoneNumber) async {
    FirebaseAuth auth = FirebaseAuth.instance;

    await auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
      },
      verificationFailed: (FirebaseAuthException e) {
        print('Verification failed for phone number: $phoneNumber, error: ${e.message}');
      },
      codeSent: (String verificationId, int? resendToken) async {
        setState(() {
          _verificationId = verificationId;
        });
        // Navigate to OTP verification screen using MaterialPageRoute
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OTPVerificationScreen(
              verificationId: _verificationId,
              phoneNumber: phoneNumber,
            ),
          ),
        );
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        // Called when auto-retrieval of OTP times out
      },
      timeout: Duration(seconds: 90), // Timeout for code to be sent
    );
  }

////////////////////////////////////////////////////////////////////////

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        // User canceled the Google Sign-in flow
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _auth.signInWithCredential(credential);

      // Get user details
      final User? user = userCredential.user;
      if (user != null) {
        final String? email = user.email;
        final String? name = user.displayName;
        final String? profileImage = user.photoURL;

        api
            .postData(
                userEmail: "$email",
                userName: "$name",
                loginBy: "google",
                profileImgPath: "$profileImage")
            .then((value) async=>{
            await prefsManager.setUserEmail(value['user_email']),
            await prefsManager.setUserId(value['user_id']),
            await prefsManager.setUserName(value['user_name']),
            await prefsManager.setProfileImagePath(value['profile_url_path']),
            await prefsManager.setLoggedIn(true),

                  print("Value : ${value}"),
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MainScreen()),
                  )
                });

        // Now you have access to the user's email, name, mobile number, and profile image
        print('Email: $email');
        print('Name: $name');
        print('Profile Image: $profileImage');
      }

      // Navigate to the main screen or perform any other actions
    } catch (e) {
      print('Error signing in with Google: $e');
      // Handle sign-in errors
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomRight,
            colors: [
              AppColors.lightred,

              AppColors.lightpink,


            ]
          )
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.lock,
                size: 70,
                color: AppColors.red,
              ),

              SizedBox(height: 50),

              IntlPhoneField(
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
                initialCountryCode: 'IN', // Initial country code (e.g., India)
                onChanged: (phone) {
                  setState(() {
                    completePhoneNumber = phone.completeNumber!;
                  });
                  print(phone.completeNumber); // Print the complete phone number
                },
              ),

              SizedBox(height: 16.0),

              CustomButton(
                text: "Request OTP",
                onPressed: () {
                  // String phoneNumber = '+${_phoneNumberController.text.trim()}';
                  String phoneNumber = '${completePhoneNumber}';
                  print("Mobile Number " + phoneNumber);
                  _verifyPhoneNumber(phoneNumber);
                },
              ),

              SizedBox(
                height: 40,
              ),

              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 1,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      'Connect with me',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Colors.grey,
                      thickness: 1,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40),

              Container(
                height: 45,
                width: double.infinity,
                child: SignInButton(
                  Buttons.google,
                  text: "Sign up with Google",
                  onPressed: _signInWithGoogle,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
