import 'package:ecommerce/APPFont/appFont.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatefulWidget {

  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 10),
          child: Container(
            child: Column(
              children: [
                _buildOrderDetails(
                    image: '',
                    title: 'MOBILE OPPO PHONE RAM 12GB ',
                    subtitle: 'DELIVERY DATE 20 des',
                    ontab: () {
                      print('tab succes ');
                    }),
                _buildOrderDetails(
                    image: '',
                    title: 'RING',
                    subtitle: 'DELIVERY DATE 20',
                    ontab: () {
                      print('tab succes ');
                    }),
                _buildOrderDetails(
                    image: '',
                    title: 'RING',
                    subtitle: 'DELIVERY DATE 20',
                    ontab: () {
                      print('tab succes ');
                    }),
                _buildOrderDetails(
                    image: '',
                    title: 'RING',
                    subtitle: 'DELIVERY DATE 20',
                    ontab: () {
                      print('tab succes ');
                    }),
                _buildOrderDetails(
                    image: '',
                    title: 'RING',
                    subtitle: 'DELIVERY DATE 20',
                    ontab: () {
                      print('tab succes ');
                    })
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildOrderDetails(
    {required String image,
    required String title,
    required String subtitle,
    required VoidCallback ontab}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.white, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 2,
          blurRadius: 4,
          offset: Offset(0, 2),
        )
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(6.0),
      child: ListTile(
        leading: Image.network(
          image,
          width: 100,
          height: 100,
          errorBuilder: (context, error, stackTrace) {
            return SizedBox(
              height: 100,
              width: 50,
              child: Icon(
                Icons.image,
                color: Colors.grey,
                size: 22,
              ),
            );
          },
        ),
        title: Text(
          title,
          style: AppFonts.textTheme.labelLarge,
        ),
        subtitle: Text(
          subtitle,
          style: AppFonts.textTheme.labelSmall,
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 14),
        onTap: ontab,
      ),
    ),
  );
}
