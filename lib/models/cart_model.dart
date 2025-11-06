// import 'package:flutter/material.dart';
//
// class Cart {
//   final int id;
//   final String title;
//   final double price;
//   final String description;
//   final String category;
//   final String image;
//   int quantity; // Add quantity field
//
//   Cart({
//     required this.id,
//     required this.title,
//     required this.price,
//     required this.description,
//     required this.category,
//     required this.image,
//     this.quantity = 1, // Default quantity to 1
//   });
//
//   factory Cart.fromJson(Map<String, dynamic> json) {
//     return Cart(
//       id: json['id'],
//       title: json['title'],
//       price: json['price'].toDouble(),
//       description: json['description'],
//       category: json['category'],
//       image: json['image'],
//     );
//   }
// }
