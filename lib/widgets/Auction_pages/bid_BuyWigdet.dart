
import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/material.dart';


class BidWidget extends StatefulWidget {
  final TextEditingController bidController;
  final Future<void> Function(String, String, String) onBidPlaced;

  BidWidget({
    required this.bidController,
    required this.onBidPlaced,
  });

  @override
  _BidWidgetState createState() => _BidWidgetState();
}

class _BidWidgetState extends State<BidWidget> {
  bool _isLoading = false;
  String _errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2), // Shadow position
          ),
        ],
      ),

      padding: EdgeInsets.all(12.0),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Buy Bid",
            style: AppFonts.textTheme.titleMedium
          ),

          SizedBox(height: 8),

          TextFormField(
            controller: widget.bidController,
            decoration: InputDecoration(
              labelText: 'Bid Amount',
              labelStyle: AppFonts.textTheme.bodySmall,
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.monetization_on), // Optional icon
            ),
            keyboardType: TextInputType.number,
          ),

          SizedBox(height: 8),

          if (_isLoading)
            Center(child: CircularProgressIndicator())
          else
            ElevatedButton(
              onPressed: () async {
                final bidAmount = widget.bidController.text;
                if (bidAmount.isEmpty || double.tryParse(bidAmount) == null) {
                  setState(() {
                    _errorMessage = 'Please enter a valid bid amount.';
                  });
                  return;
                }
                setState(() {
                  _isLoading = true;
                  _errorMessage = '';
                });
                try {
                  await widget.onBidPlaced(
                    'USER_D9D7A7DB', // Example userId, replace with actual
                    'Approved_Ide73346a5e5624d', // Example auctionApprovalId, replace with actual
                    bidAmount,
                  );
                  // Display success message or perform additional actions
                } catch (e) {
                  setState(() {
                    _errorMessage = 'Failed to place bid. Please try again.';
                  });
                } finally {
                  setState(() {
                    _isLoading = false;
                  });
                }
              },

              child: Text('Place Bid',style: AppFonts.textTheme.bodyMedium),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: AppColors.myThemeColor,
                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 24.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),

          if (_errorMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Text(
                _errorMessage,
                style: TextStyle(color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }
}
