
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderSummary extends StatelessWidget {
  final int items;
  final int? Quentity;
  final double subtotal;
  final double discount;
  final double deliveryCharges;
  final double total;

  OrderSummary({
    required this.items,
    required this.Quentity,
    required this.subtotal,
    required this.discount,
    required this.deliveryCharges,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[50]!,width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Summary',
            style: GoogleFonts.labrada(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          SizedBox(height: 5),

          buildSummaryRow('Items', '${items}/${Quentity}', context),
          buildSummaryRow('Subtotal', '₹${subtotal.toStringAsFixed(2)}/-', context),
          buildSummaryRow('Discount', '₹${discount.toStringAsFixed(2)}/-', context),
          buildSummaryRow('Delivery Charges', '₹${deliveryCharges.toStringAsFixed(2)}/-', context),
          Divider(color: Colors.grey),
          buildSummaryRow('Total', '₹${total.toStringAsFixed(2)}/-', context, isTotal: true),
        ],
      ),
    );
  }

  Widget buildSummaryRow(String label, String value, BuildContext context, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.labrada(
              fontSize: 13,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.grey[700],
            ),
          ),
          Text(
            value,
            style: GoogleFonts.labrada(
              fontSize: 13,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}
