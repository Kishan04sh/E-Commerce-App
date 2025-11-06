import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishlistProvider with ChangeNotifier {
  Set<String> _wishlistItems = {}; // Use a set to store wishlist item IDs

  WishlistProvider() {
    _loadWishlist();
  }

  bool isInWishlist(String veriantId) {
    return _wishlistItems.contains(veriantId);
  }

  Future<void> addToWishlist(String veriantId) async {
    _wishlistItems.add(veriantId);
    notifyListeners();
    await _saveWishlist();
  }

  Future<void> removeFromWishlist(String veriantId) async {
    _wishlistItems.remove(veriantId);
    notifyListeners();
    await _saveWishlist();
  }

  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final wishlist = prefs.getStringList('wishlist') ?? [];
    _wishlistItems = wishlist.toSet();
    notifyListeners();
  }

  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('wishlist', _wishlistItems.toList());
  }


}
