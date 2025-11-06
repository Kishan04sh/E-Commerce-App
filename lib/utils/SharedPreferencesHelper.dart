/*
import 'package:ecommerce/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static const String CART_KEY = 'cart';
  static const String WISHLIST_KEY = 'wishlist';

  static Future<void> saveCart(List<Product> cartItems) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartIds = cartItems.map((item) => item.id.toString()).toList();
    await prefs.setStringList(CART_KEY, cartIds);
  }

  static Future<List<Product>> getCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? cartIds = prefs.getStringList(CART_KEY);
    List<Product> cartItems = [];
    if (cartIds != null) {
      // Retrieve products based on cartIds from your products list or database
      // and add them to the cartItems list.
      // Example:
      */
/*
      for (String id in cartIds) {
        Product? product = getProductById(int.parse(id));
        if (product != null) {
          cartItems.add(product);
        }
      }
      *//*

    }
    return cartItems;
  }

  static Future<void> saveWishlist(List<Product> wishlistItems) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> wishlistIds = wishlistItems.map((item) => item.id.toString()).toList();
    await prefs.setStringList(WISHLIST_KEY, wishlistIds);
  }

  static Future<List<Product>> getWishlist() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? wishlistIds = prefs.getStringList(WISHLIST_KEY);
    List<Product> wishlistItems = [];
    if (wishlistIds != null) {
      // Retrieve products based on wishlistIds from your products list or database
      // and add them to the wishlistItems list.
      // Example:
      */
/*
      for (String id in wishlistIds) {
        Product? product = getProductById(int.parse(id));
        if (product != null) {
          wishlistItems.add(product);
        }
      }
      *//*

    }
    return wishlistItems;
  }
}
*/
