
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../APPFont/appFont.dart';
import '../Colors/app_colors.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  late Razorpay _razorpay;
  String _selectedPaymentMethod = 'Credit/Debit Card';

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print('Payment successful: ${response.paymentId}');
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print('Payment failed: ${response.code} - ${response.message}');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print('External Wallet selected: ${response.walletName}');
  }

  void openCheckout() {
    var options = {
      'key': 'rzp_test_YE4lvGmRDkoww6', /// Replace with your actual API key
      'amount': 500000,    /// Amount in paisa (50000 paisa = 500 INR)
      'name': 'Acme Corp.',
      'description': 'Fine T-Shirt',
      'prefill': {
        'contact': '8828140355',
        'email': 'kishan123@gamil.com',
      },
      'external': {
        'wallets': ['paytm'],
      },
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Payment Page', style: AppFonts.textTheme.titleLarge),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg, size: 22),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.grey[50],
          width: double.infinity,
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'Select a payment method',
                  style: AppFonts.textTheme.displaySmall,
                ),
              ),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                elevation: 2,
                child: Column(
                  children: [
                    _buildPaymentOption(
                      label: 'Credit/Debit Card',
                      icon: Icons.credit_card,
                      value: 'Credit/Debit Card',
                    ),
                    Divider(),
                    _buildPaymentOption(
                      label: 'Net Banking',
                      icon: Icons.account_balance,
                      value: 'Net Banking',
                    ),
                    Divider(),
                    _buildPaymentOption(
                      label: 'UPI',
                      icon: Icons.phone_android,
                      value: 'UPI',
                    ),
                    Divider(),
                    _buildPaymentOption(
                      label: 'Wallets',
                      icon: Icons.account_balance_wallet,
                      value: 'Wallets',
                    ),
                    Divider(),
                    _buildPaymentOption(
                        label: 'Cash on Delivery',
                        icon: Icons.account_balance_wallet_outlined,
                        value: 'Cash on Delivery'),
                  ],
                ),
              ),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  openCheckout(); // Call the payment function
                },
                child: Text(
                  'Proceed to Pay',
                  style: GoogleFonts.labrada(
                    color: AppColors.lightWhiteBg,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.myThemeColor,
                  minimumSize: Size(double.infinity, 40),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption({
    required String label,
    required IconData icon,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.myThemeColor),
      title: Text(label, style: AppFonts.textTheme.bodyLarge),
      trailing: Radio<String>(
        value: value,
        groupValue: _selectedPaymentMethod,
        onChanged: (String? newValue) {
          setState(() {
            _selectedPaymentMethod = newValue!;
          });
        },
        activeColor: AppColors.myThemeColor,
      ),
      onTap: () {
        setState(() {
          _selectedPaymentMethod = value;
        });
      },
    );
  }
}
