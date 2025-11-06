import 'dart:convert';

import 'package:ecommerce/models/MailServiceModal.dart';
import 'package:ecommerce/models/TopDealModal.dart';
import 'package:ecommerce/models/auction_product_model.dart';
import 'package:ecommerce/models/banner_data.dart';
import 'package:ecommerce/models/category_model.dart';
import 'package:ecommerce/models/festival_modal.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/models/subServicesModal.dart';
import 'package:http/http.dart' as http;

import '../models/BidTopFiveModal.dart';
import '../models/SubServicesDetailsModal.dart';
import '../models/addressfetchmodal.dart';
import '../models/cartmodel.dart';
import '../models/product.dart';
import '../models/sub_category.dart';


class Api {
  final String apiUrl2 = 'https://ecommercebtc.mypremises.in/rest';



  /////////////////////////////////////////////////////////// fetch address userid

  Future<UserAddressResponse> fetchAddress({required String userId}) async {
    final response = await http.post(
      Uri.parse('$apiUrl2/address/loadUserAddressDataByUserId'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'userId': userId},
    );
    if (response.statusCode == 200) {
      print('Fetched address successfully');
      final Map<String, dynamic> responseData = json.decode(response.body);
      return UserAddressResponse.fromJson(responseData);
    } else {
      print('Failed to fetch address: ${response.statusCode}');
      throw Exception('Failed to fetch address: ${response.statusCode}');
    }
  }

////////////////////////////////////////////////// delete address 

  Future<void> deleteAddress({required String addressId}) async {
    final response = await http.post(
      Uri.parse('$apiUrl2/address/deleteAddress'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'addressId': addressId},
    );

    if (response.statusCode == 200) {
      print('Address deleted successfully');
    } else {
      print('Failed to delete address: ${response.statusCode}');
      throw Exception('Failed to delete address: ${response.statusCode}');
    }
  }
  
//////////////////////////////////////////// add address filed

Future<void> saveAddressDetails({
  required String userId,
  required String addressId,
  required String mobileNo,
  required String address,
  required String pincode,
  required String city,
  required String state,
  required String firstName,
  required String lastName,
  required String email,
}) async {
  final response = await http.post(Uri.parse('$apiUrl2/address/saveAddressData'),
    headers: {
      'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: {
      'userId': userId,
      'addressId': addressId,
      'mobile_no': mobileNo,
      'address': address,
      'pincode': pincode,
      'city': city,
      'state': state,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
    },
  );
  if (response.statusCode == 200) {
    print('Address saved successfully');
  } else {
    print('Failed to save address: ${response.statusCode}');
    throw Exception('Failed to save address: ${response.statusCode}');
  }
}

/////////////////////////////////////////////////////////////////login with mobile
  Future<Map<String, dynamic>> loginByMobile({
    required String mobileNo,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/userDetailService/userLogin'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'mobile_no': mobileNo,
          'login_by': 'mobile',
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to log in using mobile number');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }

  ////////////////////////////////////////////////////login by google
  Future<Map<String, dynamic>> postData({
    required String userEmail,
    required String userName,
    required String loginBy,
    required String profileImgPath,
  }) async {
   try{

     final response = await http.post(
       Uri.parse('$apiUrl2/userDetailService/userLogin'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'user_email': userEmail,
        'user_name': userName,
        'login_by': loginBy,
        'profile_img_path': profileImgPath,
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data');
    }

   }catch(e){
    throw Exception('Network error occurred: $e');
   }
  }


////////////////////////////////////////////////////////// festival api


  Future<FestivalModal> fetchFestival() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl2/festivalApi/get_all_festival'));
      if (response.statusCode == 200) {
        print(response.body); // Log the response body
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return FestivalModal.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to load festivals');
      }
    } catch (e) {
      print('Network error occurred: $e');
      throw Exception('Network error occurred: $e');
    }
  }


  ////////////////////////////////////////////////////////////get all banner
    Future<List<BannerData>> fetchBannerData() async {
   try{
     final response = await http.get(
      Uri.parse('$apiUrl2/bannerApi/getDetail'),
    );

    if (response.statusCode == 200) {
      return parseBannerData(response.body);
    } else {
      throw Exception('Failed to fetch banner data');
    }
   }catch(e){
     throw Exception('Network error occurred: $e');
   }
  }
  List<BannerData> parseBannerData(String responseBody) {
    final parsed = jsonDecode(responseBody)['bannerDataList']
        .cast<Map<String, dynamic>>();
    return parsed.map<BannerData>((json) => BannerData.fromJson(json)).toList();
  }

  ////////////////////////////////////////////////////////////// get product by variant id

  Future<WatchlistProduct> getProductByVariantId({required String variantId}) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/productApi/get_product_by_variantId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'variant_id': variantId},
      );
      print('Response body: ${response.body}');
      if (response.statusCode == 200) {
        return WatchlistProduct.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to fetch products. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Network error occurred: $e');
      throw Exception('Network error occurred: $e');
    }
  }

  ////////////////////////////////////////////////////////////////get all products
    Future<ProductModel> getAllProducts() async {
    try{
      final response = await http.get(Uri.parse('$apiUrl2/productApi/get_all_product'));

    if (response.statusCode == 200) {
      return ProductModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch products');
    }
    }catch(e){
      print('error $e');
      throw Exception('Network error occurred: $e');
    }
  }
/////////////////////////////////////////////////////////////// get service main data

  Future<MainServiceResponse> getMainServiceData() async{
    try{
      final response = await http.get(Uri.parse('$apiUrl2/services/loadAllMainServiceData'));
      if(response.statusCode==200){
        return MainServiceResponse.fromJson(jsonDecode(response.body));
      }else{
        throw Exception('failed to fetch service');
      }
    }catch (e) {
      throw Exception('Network error $e');
    }
  }

  //////////////////////////////////////////////////////////////////// subServices data

  Future<SubServiceResponse> getSubServices({required String MainServiceId}) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/services/loadAllSubServiceDataByMainServiceId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'mainServiceId': MainServiceId},
      );
      if (response.statusCode == 200) {
        return SubServiceResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load sub services');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }
//////////////////////////////////////////////////////////////////sub service details by id

  Future<SubServicesDetails> getSubServicesDetails({required String subServiceId}) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/services/loadAllServiceDataBySubServiceId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'subServiceId': subServiceId},
      );
      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return SubServicesDetails.fromJson(responseData);
      } else {
        throw Exception('Failed to load sub-services details: ${response.reasonPhrase}');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }
////////////////////////////////////////////////////////////////////////////////////////show all service details

  Future<SubServicesDetails> showAllServicesDetails({required String MainServiceId}) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/services/loadAllServiceDataByMainServiceId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'mainServiceId': MainServiceId},
      );
      if (response.statusCode == 200) {
        final Data = jsonDecode(response.body);
        return SubServicesDetails.fromJson(Data);
      } else {
        throw Exception('Failed to load sub-services details: ${response.reasonPhrase}');
      }
    } catch (e) {
      print(' error $e');
      throw Exception('Network error occurred: $e');
    }
  }

//////////////////////////////////////////////////////////////////// get all top deal product

  Future<TopDealResponse> getTopDealsData() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl2/topDealApi/get_todays_topDeal'));
      if (response.statusCode == 200) {
        return TopDealResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to fetch top Deal data');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }
  ////////////////////////////////////////////////// top 5 bid details

  Future<BiddingApiResponse?> getTopFiveBids({required String auctionApprovalId}) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/biddingApi/get_top_five_bid'),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'auction_approval_id': auctionApprovalId,
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['status'] == 'success') {
          return BiddingApiResponse.fromJson(data);
        } else {
          print('Error: ${data['message']}');
          return null;
        }
      } else {
        print('Failed to load data. Status code: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception occurred: $e');
      throw Exception(e);
    }
  }
  
///////////////////////////////////////////// save bid details

  Future<Map<String, dynamic>> SaveBidAmount({
    required String userId,
    required String auctionApprovalId,
    required String amount,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/biddingApi/saveBidDetail'),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'user_id': userId,
          'auction_approval_id': auctionApprovalId,
          'amount': amount,
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to save bid detail. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to save bid: $e');
    }
  }

  /////////////////////////////////////////////////////get all auction products
  Future<List<AuctionProduct>> fetchAllAuctionProducts() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl2/auctionApi/get_all_auction_product'));
      if (response.statusCode == 200) {
        print('Response body: ${response.body}');
        return parseAuctionProducts(response.body);
      } else {
        throw Exception('Failed to fetch auction products');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Network error occurred: $e');
    }
  }

  List<AuctionProduct> parseAuctionProducts(String responseBody) {
    final jsonMap = jsonDecode(responseBody);
    if (jsonMap == null || jsonMap['AuctionList'] == null) {
      throw Exception('Invalid response format');
    }
    final parsed = jsonMap['AuctionList'].cast<Map<String, dynamic>>();
    return parsed.map<AuctionProduct>((json) => AuctionProduct.fromJson(json)).toList();
  }


  /////////////////////////////////////////////////////////////////////


///////////////////////////////////////////// fetch categories
    Future<List<CategoryModel>> fetchCategories() async {
      final response = await http.get(Uri.parse("$apiUrl2/categoryApi/get_all_category"));

    if (response.statusCode == 200) {
      return parseCategories(response.body);
    } else {
      throw Exception('Failed to fetch categories');
    }
    
  }

    List<CategoryModel> parseCategories(String responseBody) {
    final parsed = jsonDecode(responseBody)['categoryList'].cast<Map<String, dynamic>>();
    return parsed.map<CategoryModel>((json) => CategoryModel.fromJson(json)).toList();

  }


  //////////////////////////////////////////////////////fetch subcategories
   Future<Map<String, dynamic>> fetchSubCategories({
    required String category_id,
  }) async {
   try{
     final response = await http.post(
       Uri.parse('$apiUrl2/categoryApi/get_subCategory_by_categoryId'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'category_id': category_id,
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
   }catch(e){
     throw Exception('Network error occurred: $e');
   }
  }

  ////////////////////////////////////////////////
  Future<List<SubCategory>> AfetchSubCategories(List<String> categoryIds) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/categoryApi/get_subCategory_by_categoryId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'category_id': categoryIds.join(''), // Join category IDs as a comma-separated string
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        if (responseData['status'] == 'success') {
          List<dynamic> jsonData = responseData['subCategoryList'];
          return jsonData.map((data) => SubCategory.fromJson(data)).toList();
        } else {
          throw Exception(responseData['message']);
        }
      } else {
        throw Exception('Failed to load subcategories');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }



/////////////////////////////////////////////////////////////////////////////////category by id
 Future<ProductModel> fetchProductsByCategoryId(String categoryId) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/productApi/get_product_by_CategoryId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'category_id': categoryId},
      );

      if (response.statusCode == 200) {
        print('response.body ${response.body}');
        return ProductModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }


///////////////////////////////////////////////////////////////////// get all product by subcategory

  Future<ProductModel> fetchProductsBySubcategory(String subCategoryId) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/productApi/get_product_by_SubCategoryId'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'subCategory_id': subCategoryId,},
      );

      if (response.statusCode == 200) {
        return ProductModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }

//////////////////////////////////////////////// add to cart

  Future<Map<String, dynamic>> addToCart({
    required String userId,
    required String variantId,
    required String productPrice,
    required dynamic productfrom,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/addtocartapi/save'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'userId': userId,
          'variantId': variantId,
          'productPrice': productPrice,
          'productFrom': productfrom,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to add item to cart');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }



// Add this method to fetch cart details
  Future<CartModel> getCartDetails(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$apiUrl2/addtocartapi/get?userId=$userId'),
      );

      if (response.statusCode == 200) {
        return CartModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to fetch cart details');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }


  //////////////////////////////////////////////////////////

  // Increase quantity
  Future<Map<String, dynamic>> increaseQuantity({
    required String cartId,
    required String productUnitPrice,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/addtocartapi/increasequantity'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'cartId': cartId,
          'productUnitPrice': productUnitPrice,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to increase quantity');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }

/////////////////////////////////////////////////////////////

  // decrement quantity
  Future<Map<String, dynamic>> decreaseQuantity({
    required String cartId,
    required String productUnitPrice,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/addtocartapi/decreasequantity'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'cartId': cartId,
          'productUnitPrice': productUnitPrice,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to increase quantity');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }
/////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> removeFromCart(String cartId) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/addtocartapi/remove'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'cartId': cartId,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to remove item from cart: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }

//////////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> addToWishlist(String userId, String variantId , String productfrom) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/wishlistapi/save'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'userId': userId,
          'variantId': variantId,
          'productFrom': productfrom,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to add product to wishlist: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }


/////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> getWishlistData(String userId) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl2/wishlistapi/get_asPer_user_id'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'userId': userId,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to fetch wishlist data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error occurred: $e');
    }
  }

  //////////////////////////////////////////////////////////////////

  Future<Map<String, dynamic>> removeWishlistItem(String wishlistId) async {
    final url = Uri.parse('$apiUrl2/wishlistapi/remove');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'wishlistId': wishlistId,
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to remove item from wishlist');
    }
  }



}

/*
List<Product> parseProducts(String responseBody) {

  final parsed = jsonDecode(responseBody).cast<Map<String, dynamic>>();

  return parsed.map<Product>((json) => Product.fromJson(json)).toList();

  
}
*/
