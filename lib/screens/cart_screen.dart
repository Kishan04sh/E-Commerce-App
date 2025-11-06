
import 'package:ecommerce/screens/product_Details_Page/Cart_product_details.dart';
import 'package:ecommerce/widgets/address/addressScreen.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/cartmodel.dart';
import 'package:ecommerce/widgets/order_summary.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../APPFont/appFont.dart';
import '../utils/SharedPreferencesManager.dart';
import '../utils/api.dart';
import '../utils/card_provider.dart';

class CartScreen extends StatefulWidget {
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late SharedPreferencesManager prefsManager;
  late CartModel cartModel = CartModel(cartDetailList: [], message: '', status: '');

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
    fetchCartDetails();
  }

  Future<void> fetchCartDetails() async {
    String? userId = await prefsManager.getUserId();
    try {
      cartModel = await Api().getCartDetails(userId!);
      setState(() {});
    } catch (e) {
      print('Error fetching cart details: $e');
      _showSnackBar('Error fetching cart details: $e');
    }
  }

  void _increaseQuantity(cartId, productUnitPrice) async {
    try {
      final response = await Api().increaseQuantity(
        cartId: cartId,
        productUnitPrice: productUnitPrice,
      );
      if (response['status'] == 'success') {
        fetchCartDetails();
      } else {
        _showSnackBar(response['message']);
        fetchCartDetails();
      }
    } catch (e) {
      _showSnackBar('Error increment item from cart: $e');
      fetchCartDetails();
    }
  }

  void _decrementQuantity(cartId, productUnitPrice) async {
    try {
      final response = await Api().decreaseQuantity(
        cartId: cartId,
        productUnitPrice: productUnitPrice,
      );
      print('Decrease Quantity Response: $response');
      if (response['status'] == 'success') {
        fetchCartDetails();
      } else {
        _showSnackBar(response['message']);
        fetchCartDetails();
      }
    } catch (e) {
      _showSnackBar('Error updating quantity: $e');
      fetchCartDetails();
    }
  }

  void _removeFromCart(String cartId) async {
    setState(() {
      cartModel.cartDetailList?.removeWhere((item) => item.cartId == cartId);
    });
    try {
      final response = await Api().removeFromCart(cartId);
      if (response['status'] == 'success') {
        Provider.of<CartProvider>(context, listen: false).updateCart();
        _showSnackBar(response['message']);
        fetchCartDetails();
      } else {
        _showSnackBar(response['message']);
        fetchCartDetails();
      }
    } catch (e) {
      _showSnackBar('Error removing item from cart: $e');
      fetchCartDetails();
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppFonts.textTheme.bodyMedium,
        ),
        backgroundColor: AppColors.myThemeColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double subtotal = cartModel.cartDetailList?.fold(
          0.0,
          (sum, item) {
            double itemPrice =
                double.tryParse(item.productTotalPrice ?? '0.0') ?? 0.0;
            return sum! + itemPrice;
          },
        ) ??
        0.0;
    double discount = 10.0;
    double deliveryCharges = 50.0;
    double total = subtotal - discount + deliveryCharges;

//////////////////////////////////////////////////////////////////////
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Cart', style: AppFonts.textTheme.titleLarge),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg),
      ),
      body: cartModel.cartDetailList!.isEmpty
          ? Center(child: Text('Your cart is empty.'))
          : Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 80),
                  child: Column(
                    children: [
                      Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 9, vertical: 0),
                        color: Colors.white,
                        child: ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: cartModel.cartDetailList?.length,
                          itemBuilder: (context, index) {
                            final cartItem = cartModel.cartDetailList?[index];

                            return Container(
                              margin: EdgeInsets.symmetric(vertical: 1),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: Colors.grey[50]!, width: 1),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1.0,
                                    blurRadius: 1,
                                    offset: Offset(0, 1), // Shadow position
                                  ),
                                ],
                              ),
                              child: GestureDetector(
                                onTap: (){
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              CartProductDetails(
                                                  cart: cartItem,)
                                      ));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          cartItem
                                                      ?.productVariantList
                                                      ?.variantImgList
                                                      ?.isNotEmpty ==
                                                  true
                                              ? "${Constants().apiUrl}${cartItem!.productVariantList!.variantImgList![0].variantImgURL}"
                                              : '',
                                          width: 80,
                                          height: 90,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return SizedBox(
                                              height: 80,
                                              width: 90,
                                              child: Icon(
                                                Icons.image,
                                                size: 25,
                                                color: AppColors.lightWhiteBg,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              cartItem?.productName ??
                                                  'Unknown Product',
                                              style:
                                                  AppFonts.textTheme.titleMedium,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              "Price: ${cartItem?.productTotalPrice ?? 'N/A'}",
                                              style: AppFonts.textTheme.bodySmall,
                                            ),
                                            SizedBox(height: 8),
                                            Container(
                                              height: 36,
                                              width: 140,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                color: AppColors.lightWhiteBg,
                                              ),
                                              child: Row(
                                                children: [
                                                  IconButton(
                                                    icon: Icon(Icons.remove),
                                                    onPressed: () {
                                                      _decrementQuantity(
                                                          "${cartItem?.cartId}",
                                                          "${cartItem?.productVariantList?.price}");
                                                      initializeSharedPreferences();
                                                    },
                                                    color: Colors.red,
                                                    iconSize: 24,
                                                  ),
                                                  Container(
                                                    alignment: Alignment.center,
                                                    width: 40,
                                                    child: Text(
                                                      "${cartItem?.productQuantity}",
                                                      style: AppFonts
                                                          .textTheme.bodyLarge,
                                                    ),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(Icons.add),
                                                    onPressed: () {
                                                      _increaseQuantity(
                                                          "${cartItem?.cartId}",
                                                          "${cartItem?.productVariantList?.price}");
                                                      initializeSharedPreferences();
                                                    },
                                                    color: Colors.green,
                                                    iconSize: 24,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        width: 38,
                                        height: 38,
                                        decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: Center(
                                          child: IconButton(
                                            icon: Icon(Icons.delete),
                                            onPressed: () {
                                              _removeFromCart(
                                                  "${cartItem?.cartId}");
                                              initializeSharedPreferences();
                                            },
                                            color: Colors.red,
                                            iconSize: 22,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      ///////////////////////////////////////////////////////////////////////// down part

                      if (cartModel.cartDetailList!.isNotEmpty)
                        Container(
                            margin: EdgeInsets.symmetric(
                                vertical: 0, horizontal: 9),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: OrderSummary(
                              items: cartModel.cartDetailList!.length,
                              Quentity: cartModel.cartDetailList![0].productQuantity,
                              subtotal: subtotal,
                              discount: discount,
                              deliveryCharges: deliveryCharges,
                              total: total,
                            )),
                    ],
                  ),
                ),

                cartModel.cartDetailList!.isEmpty
                    ? SizedBox.shrink()
                    : Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          margin:
                              EdgeInsets.symmetric(horizontal: 13, vertical: 4),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Addressscreen()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.myThemeColor,
                              padding: EdgeInsets.symmetric(vertical: 10),
                            ),
                            child: Text('Check Out',
                                style: GoogleFonts.labrada(
                                    fontSize: 15,
                                    color: AppColors.lightWhiteBg)),
                          ),
                        ),
                      ),

                ////////////////////////////////////////////////////////////
              ],
            ),
    );
  }
}
