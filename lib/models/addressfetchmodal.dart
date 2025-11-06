// Define the UserAddress model
class UserAddress {
  final String firstName;
  final String lastName;
  final String pincode;
  final String address;
  final String city;
  final String mobileNo;
  final String state;
  final String createdOn;
  final String addressId;

  UserAddress({
    required this.firstName,
    required this.lastName,
    required this.pincode,
    required this.address,
    required this.city,
    required this.mobileNo,
    required this.state,
    required this.createdOn,
    required this.addressId,
  });

  factory UserAddress.fromJson(Map<String, dynamic> json) {
    return UserAddress(
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      pincode: json['pincode'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      mobileNo: json['mobileNo'] ?? '',
      state: json['state'] ?? '',
      createdOn: json['createdOn'] ?? '',
      addressId: json['addressId'] ?? '',
    );
  }
}

// Define the UserAddressResponse model
class UserAddressResponse {
  final List<UserAddress> userAddressList;
  final String message;
  final String status;

  UserAddressResponse({
    required this.userAddressList,
    required this.message,
    required this.status,
  });

  factory UserAddressResponse.fromJson(Map<String, dynamic> json) {
    var list = json['UserAddressList'] as List;
    List<UserAddress> addressList = list.map((i) => UserAddress.fromJson(i)).toList();

    return UserAddressResponse(
      userAddressList: addressList,
      message: json['message'] ?? '',
      status: json['status'] ?? '',
    );
  }
}

// Row(
//   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   children: [
//     ElevatedButton(
//       onPressed: () {
//       },
//       child: Text(
//         'Deliver to this address',
//         style: GoogleFonts.labrada(color: AppColors.lightWhiteBg, fontSize: 14),
//       ),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.myThemeColor,
//         minimumSize: Size(120, 38),
//       ),
//     ),
//     ElevatedButton(
//       onPressed: () {
//       },
//       child: Text(
//         'Edit Address',
//         style: GoogleFonts.labrada(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
//       ),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.lightWhiteBg,
//         minimumSize: Size(80, 30),
//       ),
//     ),
//   ],
// )
//
//
//
//
