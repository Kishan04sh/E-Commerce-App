import 'package:flutter/material.dart';
import 'package:ecommerce/models/cartmodel.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:ecommerce/utils/SharedPreferencesManager.dart';

class CartProvider with ChangeNotifier {
  late SharedPreferencesManager _prefsManager;
  late CartModel _cartModel = CartModel(cartDetailList: [], message: '', status: '');
  CartModel get cartModel => _cartModel;

  CartProvider() {
    _initializeSharedPreferences();
  }

  Future<void> _initializeSharedPreferences() async {
    _prefsManager = await SharedPreferencesManager.getInstance();
    await fetchCartDetails();
  }

  Future<void> fetchCartDetails() async {
    String? userId = await _prefsManager.getUserId();
    try {
      _cartModel = await Api().getCartDetails(userId!);
      notifyListeners(); // Notify listeners to update the UI
    } catch (e) {
      print('Error fetching cart details: $e');
    }
  }

  void updateCart() {
    fetchCartDetails();
  }

}
