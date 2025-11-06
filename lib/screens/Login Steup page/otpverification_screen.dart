/*
import 'dart:async';

import 'package:ecommerce/screens/MainPage/main_screen.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pin_input_text_field/pin_input_text_field.dart';

class OTPVerificationScreen extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;

  OTPVerificationScreen({required this.verificationId, required this.phoneNumber});

  @override
  _OTPVerificationScreenState createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  String _errorMessage = '';
  bool _resendEnabled = false;
  int _resendTime = 10;
     final Api api = Api();

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_resendTime > 0) {
          _resendTime--;
        } else {
          _resendEnabled = true;
          _timer?.cancel();
        }
      });
    });
  }

  void resendOTP() {
    setState(() {
      _resendTime = 90;
      _resendEnabled = false;
      startTimer();
      _errorMessage = '';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('OTP resent successfully')),
    );

  }


   String extractLast10Digits(String phoneNumber) {
    if (phoneNumber.length <= 10) {
      return phoneNumber;
    } else {
      return phoneNumber.substring(phoneNumber.length - 10);
    }
  }

  Future<void> _verifyOTP(BuildContext context, String otp) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: widget.verificationId,
      smsCode: otp,
    );

    try {
      await auth.signInWithCredential(credential);
      // Authentication successful, show success message and navigate to MainScreen
      setState(() {
        _errorMessage = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OTP verified successfully')),
      );



   // After OTP verification, call loginByMobile API to save user data
    try {

      String mobileNo = extractLast10Digits(widget.phoneNumber);
      print('Mobile Number: $mobileNo');
      Map<String, dynamic> response = await Api().loginByMobile(mobileNo: mobileNo);
      // Handle the response as needed
        Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
      print('Login response: $response');
    } catch (e) {
      print('Error calling loginByMobile API: $e');
      // Print the error message for debugging
      print('Error message: ${e.toString()}');
      // Handle API call error
    }


    } catch (e) {
      print('Error verifying OTP: $e');
      String errorMessage = 'Oops! An error occurred during OTP verification.';
      if (e is FirebaseAuthException) {
        switch (e.code) {
          case 'invalid-verification-code':
            errorMessage = 'Invalid OTP entered. Please try again.';
            break;
          case 'session-expired':
            errorMessage = 'OTP session expired. Please request a new OTP.';
            break;
          // Add more cases as needed for specific error codes
          default:
            errorMessage = 'Error: ${e.message}';
            break;
        }
      }
      setState(() {
        _errorMessage = errorMessage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('OTP Verification'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Enter the OTP sent to ${widget.phoneNumber}'), // Display the phone number
            SizedBox(height: 16.0),


            PinInputTextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              decoration: UnderlineDecoration(
                colorBuilder: PinListenColorBuilder(Colors.black, Colors.black),
                textStyle: TextStyle(fontSize: 20.0, color: Colors.black),
              ),
              autoFocus: true,
              pinLength: 6,
              onSubmit: (pin) {
                String otp = pin.trim();
                _verifyOTP(context, otp);
              },
            ),




            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                String otp = _otpController.text.trim();
                _verifyOTP(context, otp);
              },
              child: Text('Verify OTP'),
            ),
            SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: _resendEnabled ? () => resendOTP() : null,
                  child: Text(
                    'Resend OTP',
                    style: _resendEnabled? TextStyle(color: Colors.blue):TextStyle(color: Colors.grey),
                  ),
                ),
                Text(
                  _resendEnabled ? '' :'in $_resendTime seconds',
                  style: TextStyle(color: Colors.blue),
                ),
              ],
            ),

            if (_errorMessage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _errorMessage,
                  style: TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
*/


import 'dart:async';
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/screens/MainPage/main_screen.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../utils/SharedPreferencesManager.dart';

class OTPVerificationScreen extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;

  OTPVerificationScreen({required this.verificationId, required this.phoneNumber});

  @override
  _OTPVerificationScreenState createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  String _errorMessage = '';
  bool _resendEnabled = false;
  int _resendTime = 60;
  final Api api = Api();
  late SharedPreferencesManager prefsManager;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
    startTimer();
    _otpController.addListener(() {
      if (_otpController.text.length == 6) {
        _verifyOTP(_otpController.text.trim());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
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

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_resendTime > 0) {
          _resendTime--;
        } else {
          _resendEnabled = true;
          _timer?.cancel();
        }
      });
    });
  }

  void resendOTP() async {
    setState(() {
      _resendTime = 60;
      _resendEnabled = false;
      startTimer();
      _errorMessage = '';
    });

    try {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OTP resent successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to resend OTP')),
      );
    }
  }

  String extractLast10Digits(String phoneNumber) {
    return phoneNumber.length <= 10 ? phoneNumber : phoneNumber.substring(phoneNumber.length - 10);
  }

  Future<void> _verifyOTP(String otp) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: widget.verificationId,
      smsCode: otp,
    );

    try {
      await auth.signInWithCredential(credential);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OTP verified successfully',style: AppFonts.textTheme.bodyMedium,),
        backgroundColor: AppColors.myThemeColor,),
      );

      String mobileNo = extractLast10Digits(widget.phoneNumber);
      Map<String, dynamic> response = await api.loginByMobile(mobileNo: mobileNo);
      await prefsManager.setLoggedIn(true);
      navigateToMainScreen();
    } catch (e) {
      String errorMessage = 'Oops! An error occurred during OTP verification.';
      if (e is FirebaseAuthException) {
        switch (e.code) {
          case 'invalid-verification-code':
            errorMessage = 'Invalid OTP entered. Please try again.';
            break;
          case 'session-expired':
            errorMessage = 'OTP session expired. Please request a new OTP.';
            break;
          default:
            errorMessage = 'Error: ${e.message}';
            break;
        }
      }
      setState(() {
        _errorMessage = errorMessage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('OTP Verification',style: AppFonts.textTheme.titleLarge,),
        backgroundColor: AppColors.myThemeColor,
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg,size: 22),
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.lightred,
              AppColors.lightWhiteBg,
            ]
          )
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Enter the OTP sent to ${widget.phoneNumber}',
                style: TextStyle(fontSize: 18.0, color: AppColors.lightWhiteBg),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20.0),

              Pinput(
                controller: _otpController,
                length: 6,
                onCompleted: (pin) {
                  _verifyOTP(pin.trim());
                },
                defaultPinTheme: PinTheme(
                  width: 50,
                  height: 50,
                  textStyle: TextStyle(fontSize: 20, color: AppColors.myThemeColor[900]),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.myThemeColor, width: 2),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: 50,
                  height: 50,
                  textStyle: TextStyle(fontSize: 20, color: AppColors.myThemeColor[900]),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange, width: 2),
                  ),
                ),
                submittedPinTheme: PinTheme(
                  width: 60,
                  height: 60,
                  textStyle: TextStyle(fontSize: 22, color: AppColors.myThemeColor[900]),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.blueAccent.withOpacity(0.1),
                    border: Border.all(color: Colors.orange, width: 2),
                  ),
                ),
              ),

              SizedBox(height: 20.0),

              ElevatedButton(
                onPressed: () {
                  String otp = _otpController.text.trim();
                  _verifyOTP(otp);
                },
                child: Text('Verify OTP'),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: AppColors.myThemeColor[700],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 20.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _resendEnabled ? resendOTP : null,
                    child: Text(
                      'Resend OTP',
                      style: TextStyle(
                        color: _resendEnabled ? AppColors.myThemeColor : Colors.grey,
                        fontSize: 16.0,
                      ),
                    ),
                  ),
                  Text(
                    _resendEnabled ? '' : 'in $_resendTime seconds',
                    style: TextStyle(color: AppColors.myThemeColor, fontSize: 16.0),
                  ),
                ],
              ),
              if (_errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    _errorMessage,
                    style: TextStyle(color: Colors.red, fontSize: 16.0),
                  ),
                ),

            ],
          ),
        ),
      ),
    );
  }
}
