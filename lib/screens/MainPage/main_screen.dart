import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:ecommerce/screens/MainPage/account_screen.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:ecommerce/screens/MainPage/categories_screen.dart';
import 'package:ecommerce/screens/MainPage/home_screen.dart';
import 'package:ecommerce/screens/MainPage/order_screen.dart';
import 'package:ecommerce/screens/MainPage/wishlist_screen.dart';
import 'package:ecommerce/widgets/drawerPage/drawer_menu.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/card_provider.dart';


class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static List<Widget> _screens = <Widget>[
    HomeScreen(),
    CategoriesScreen(),
    OrderScreen(),
    AccountScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Ecommerce', style: AppFonts.textTheme.titleLarge,),
        iconTheme: IconThemeData(color: Colors.white, size: 20),
        actions: <Widget>[
          IconButton(
            icon: Icon(
                Icons.favorite_border_outlined, color: AppColors.red, size: 22),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                  builder: (context) => WishlistScreen(showAppBar: true,)));
            },
          ),

          _getCardNumber(),

        ],
      ),


      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),


      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        // Changed to shifting type
        backgroundColor: AppColors.myThemeColor,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            backgroundColor: AppColors.myThemeColor,
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
            backgroundColor: AppColors.myThemeColor,
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket),
            label: 'Orders',
            backgroundColor: AppColors.myThemeColor,
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',
            backgroundColor: AppColors.myThemeColor,
          ),

        ],

        currentIndex: _selectedIndex,
        selectedLabelStyle: AppFonts.textTheme.labelLarge,
        selectedItemColor: AppColors.lightWhiteBg,
        unselectedLabelStyle: AppFonts.textTheme.labelSmall,
        onTap: _onItemTapped,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),



      drawer: DrawerMenu(),
    );
  }

////////////////////////////////////
Widget _getCardNumber(){
  return GestureDetector(
    onTap: (){
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CartScreen()),
      );
    },
    child: Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        int? itemCount = cartProvider.cartModel.cartDetailList?.length;
        return Stack(
          children: <Widget>[
            IconButton(
              icon: Icon(Icons.shopping_cart_checkout_sharp, color: Colors.blue, size: 22),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
            ),
            if (itemCount! > 0)
              Positioned(
                right: 20,
                top: 6,
                child: Text(
                  '$itemCount',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        );

      },
    ),
  );
}

}