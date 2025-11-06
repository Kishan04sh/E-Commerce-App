import 'package:flutter/material.dart';

class Privacy extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Privacy Us'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Our Story',
              style: TextStyle(
                fontSize: 20, // Reduced font size for heading
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla nec velit rutrum, ultricies est eget, tempor nisl. Morbi id leo ac est pretium placerat. Sed nec ligula nec enim accumsan ultricies eget vitae risus.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'Our Mission',
              style: TextStyle(
                fontSize: 20, // Reduced font size for heading
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Proin tempus libero a urna vestibulum, id consequat nisi vestibulum. Quisque non quam at sapien sodales facilisis. Integer tincidunt mauris id libero sollicitudin consequat.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'Contact Us',
              style: TextStyle(
                fontSize: 20, // Reduced font size for heading
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Phone: 123-456-7890\nEmail: info@example.com\nAddress: 123 Main St, City, Country',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
