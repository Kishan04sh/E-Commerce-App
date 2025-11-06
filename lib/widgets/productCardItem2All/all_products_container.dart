import 'package:ecommerce/constant/constant.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:ecommerce/widgets/productCardItem2All/product_item2.dart';
import 'package:flutter/material.dart';


class AllProductsContainer extends StatefulWidget {
  final Constants constants = Constants();
  @override
  State<AllProductsContainer> createState() => _AllProductsContainerState();
}

class _AllProductsContainerState extends State<AllProductsContainer> {
  late Future<ProductModel>_productsFuture; // Declare Future<ProductModel> variable

  @override
  void initState() {
    super.initState();
    _productsFuture = Api().getAllProducts(); // Assign the future to getAllProducts result
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<ProductModel>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List<ProductData> products = snapshot.data!.productDataList;
            return GridView.count(
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              children: List.generate(
                4,
                (index) => Container(
                  color: Colors.white,
                  child: ProductItem2(
                      product: products[index], constants: widget.constants),
                ),
              ),
            );

          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error fetching products: ${snapshot.error}'),
            );
          }

          return Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}

