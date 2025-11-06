import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/Colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/addressfetchmodal.dart';
import '../../utils/SharedPreferencesManager.dart';
import '../../utils/api.dart';
import '../payment_options.dart';
import 'addressForm.dart';

class Addressscreen extends StatefulWidget {
  const Addressscreen({super.key});

  @override
  State<Addressscreen> createState() => _AddressscreenState();
}

class _AddressscreenState extends State<Addressscreen> {
  List<UserAddress>? addresses;
  late SharedPreferencesManager prefsManager;
  bool _isLoading = true;
  String? selectedAddressId; // Track the selected address

  @override
  void initState() {
    super.initState();
    initializeSharedPreferences().then((_) => fetchBYAddress());
    setState(() {
      fetchBYAddress();
    });
  }

  Future<void> fetchBYAddress() async {
    setState(() {
      _isLoading = true; // Start loading
    });
    try {
      String? userId = await prefsManager.getUserId();
      if (userId == null) {
        setState(() {
          _isLoading = false;
        });
        return;
      }
      print('userId $userId');
      UserAddressResponse response = await Api().fetchAddress(userId: userId);
      setState(() {
        addresses = response.userAddressList;
        if (addresses != null && addresses!.isNotEmpty && selectedAddressId == null) {
          selectedAddressId = addresses!.first.addressId;
        }
        _isLoading = false;
      });
    } catch (e) {
      print('Failed to fetch address: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }
///////////////////////////////////////////////////////////////// using delete
  Future<void> deleteAddress(String addressId) async {
    try {
      await Api().deleteAddress(addressId: addressId);
      setState(() {
        addresses = addresses!.where((address) => address.addressId != addressId).toList();
        if (selectedAddressId == addressId) {
          selectedAddressId = addresses!.isNotEmpty ? addresses!.first.addressId : null;
        }
      });
    } catch (e) {
      print('Failed to delete address: $e');
    }
  }


  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text('Address', style: AppFonts.textTheme.titleLarge),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg, size: 22),
      ),


      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : addresses == null || addresses!.isEmpty
          ? _buildAddAddress(
              title: 'Add a New Address',
              icon: Icons.add,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddressForm(
                      onSaveSuccess: () {
                        setState(() {
                          fetchBYAddress();
                        });
                      },
                    ),
                  ),
                );
              },
            )
          : ListView(
        children: [

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            child: Text('Select a delivery address',style: AppFonts.textTheme.displaySmall,),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: addresses!.map((address) => _buildAddressCard(address)).toList()
              ..add(
                _buildAddAddress(
                  title: 'Add a New Address',
                  icon: Icons.add,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddressForm(
                          onSaveSuccess: () {
                            setState(() {
                              fetchBYAddress();
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
          ),
        ],
      ),
    );
  }
//////////////////////////////////////////////////////////////////////
  Widget _buildAddressCard(UserAddress address) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[100]!, width: 1),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2), // Shadow position
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Radio<String>(
                  value: address.addressId,
                  groupValue: selectedAddressId,
                  onChanged: (String? value) {
                    setState(() {
                      selectedAddressId = value;
                      print(' selectedAddressId $selectedAddressId');
                    });
                  },
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${address.firstName} ${address.lastName}', style: AppFonts.textTheme.titleMedium),
                      SizedBox(height: 5),
                      Text(address.address, style: AppFonts.textTheme.labelSmall),
                      Text('${address.city}, ${address.state}, ${address.pincode}', style: AppFonts.textTheme.labelSmall),
                      SizedBox(height: 5),
                      Text('Phone number: ${address.mobileNo}', style: AppFonts.textTheme.labelSmall),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PaymentPage()));
                },
                child: Text(
                  'Deliver to this address',
                  style: GoogleFonts.labrada(
                      color: AppColors.lightWhiteBg, fontSize: 14),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.myThemeColor,
                  minimumSize: Size(double.infinity, 34),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddressForm(
                            address: address, // Pass the address data here
                            onSaveSuccess: () {
                              setState(() {
                                fetchBYAddress();
                              });
                            },
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lightWhiteBg,
                      minimumSize: Size(100, 30),
                    ),

                    child: Row(
                      children: [
                        Icon(Icons.edit, color: Colors.blue), // Edit icon
                        SizedBox(width: 5), // Spacing between icon and text
                        Text(
                          'Edit',
                          style: GoogleFonts.labrada(
                            color: Colors.blue,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      deleteAddress(address.addressId);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lightWhiteBg,
                      minimumSize: Size(100, 30), // Adjusted for icon and text
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: Colors.red), // Delete icon
                        SizedBox(width: 5), // Spacing between icon and text
                        Text(
                          'Delete',
                          style: GoogleFonts.labrada(
                            color: Colors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }





  /////////////////////////////////////////////////
  Widget _buildAddAddress({
    required String title,
    required IconData icon,
    required Function onTap,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[200]!, width: 1),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2), // Shadow position
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.myThemeColor),
        title: Text(title, style: AppFonts.textTheme.titleMedium),
        trailing: Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () => onTap(),
      ),
    );
  }
}
