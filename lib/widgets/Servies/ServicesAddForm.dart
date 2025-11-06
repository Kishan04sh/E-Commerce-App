import 'package:ecommerce/Colors/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:pinput/pinput.dart';
import 'JaiSriRamForm.dart';

class ServicesAddForm extends StatefulWidget {
  const ServicesAddForm({super.key});

  @override
  State<ServicesAddForm> createState() => _ServicesAddFormState();
}

class _ServicesAddFormState extends State<ServicesAddForm> {
  String completePhoneNumber = '';
  String _verificationId = '';
  String _otp = '';
  bool _isCodeSent = false;
  bool _isLoading = false; // Added loading state
  final TextEditingController _otpController = TextEditingController();

  /*final PinTheme pinTheme = PinTheme(
    width: 56,
    height: 56,
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.myThemeColor[400]!),
      borderRadius: BorderRadius.circular(8),
    ),
  );*/

  void _verifyPhoneNumber(String phoneNumber) async {
    setState(() {
      _isLoading = true; // Show loading indicator
    });

    FirebaseAuth auth = FirebaseAuth.instance;

    await auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await auth.signInWithCredential(credential);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Jaisriramform(phoneNumber: phoneNumber),
          ),
        );
      },
      verificationFailed: (FirebaseAuthException e) {
        setState(() {
          _isLoading = false; // Hide loading indicator
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification failed: ${e.message}')),
        );
      },
      codeSent: (String verificationId, int? resendToken) async {
        setState(() {
          _verificationId = verificationId;
          _isCodeSent = true;
          _isLoading = false; // Hide loading indicator
        });
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        // Handle auto-retrieval timeout
        setState(() {
          _isLoading = false; // Hide loading indicator
        });
      },
      timeout: Duration(seconds: 90),
    );
  }

  void _verifyOtp() async {
    setState(() {
      _isLoading = true; // Show loading indicator
    });

    FirebaseAuth auth = FirebaseAuth.instance;
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: _verificationId,
      smsCode: _otp,
    );

    try {
      await auth.signInWithCredential(credential);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Jaisriramform(phoneNumber: completePhoneNumber),
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false; // Hide loading indicator
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error verifying OTP: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.myThemeColor,
          title: Text(
            'Phone Verify',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: AppColors.lightWhiteBg,
            ),
          ),
          iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
        ),
        body: Container(
          height: 400, // Increased height to accommodate OTP field
          width: double.infinity,
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 8,
                spreadRadius: 4,
                color: Colors.grey.withOpacity(0.3),
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 7),
                decoration: BoxDecoration(
                  color: AppColors.myThemeColor[700],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                ),
                child: Text(
                  'PHONE VERIFICATION',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.lightWhiteBg,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 16),

              IntlPhoneField(
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  labelStyle: TextStyle(color: AppColors.myThemeColor[800]),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.myThemeColor[400]!),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                ),
                initialCountryCode: 'IN',
                onChanged: (phone) {
                  setState(() {
                    completePhoneNumber = phone.completeNumber!;
                  });
                },
              ),

              SizedBox(height: 20),
              if (_isLoading)
                Center(child: CircularProgressIndicator()) // Show loading indicator
              else if (!_isCodeSent)

                ElevatedButton.icon(
                  onPressed: () {
                    String phoneNumber = '${completePhoneNumber}';
                    print("Mobile Number " + phoneNumber);
                    _verifyPhoneNumber(phoneNumber);
                  },
                  icon: Icon(Icons.phone),
                  label: Text('Verify Phone', style: TextStyle(fontSize: 14)),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: AppColors.myThemeColor[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Rounded corners
                    ),
                  ),
                )
              else
                Column(
                  children: [
                    Pinput(
                      length: 6, // Number of OTP fields
                      onChanged: (value) {
                        setState(() {
                          _otp = value;
                        });
                      },
                      controller: _otpController,
                      focusNode: FocusNode(),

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

                      // submittedPinTheme: pinTheme,
                      showCursor: true,
                      pinAnimationType: PinAnimationType.scale,
                    ),

                    SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: _verifyOtp,
                      child: Text('Submit OTP'),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: AppColors.myThemeColor[700],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
