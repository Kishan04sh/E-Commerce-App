import 'package:ecommerce/models/addressfetchmodal.dart';
import 'package:ecommerce/utils/api.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../APPFont/appFont.dart';
import '../../Colors/app_colors.dart';
import '../../utils/SharedPreferencesManager.dart';

class AddressForm extends StatefulWidget {
  final UserAddress? address;
  final VoidCallback onSaveSuccess;
  AddressForm({required this.onSaveSuccess, this.address});



  @override
  _AddressFormState createState() => _AddressFormState();
}

class _AddressFormState extends State<AddressForm> {
  final _formKey = GlobalKey<FormState>();
  late SharedPreferencesManager prefsManager;



  @override
  void initState() {
    super.initState();
    initializeSharedPreferences();
    if (widget.address != null) {
      _populateFormFields();
    }
  }

  void _populateFormFields() {
    final addr = widget.address!;
    Name.text = addr.firstName ?? '';
    Surname.text = addr.lastName ?? '';
    email.text = addr.firstName ?? '';
    mobileNo.text = addr.mobileNo ?? '';
    addressHouse.text = addr.address ?? '';
    Pincode.text = addr.pincode ?? '';
    TownCity.text = addr.city ?? '';
    State.text = addr.state ?? '';
  }

  Future<void> initializeSharedPreferences() async {
    prefsManager = await SharedPreferencesManager.getInstance();
    setState(() {});
  }

  final TextEditingController Name = TextEditingController();
  final TextEditingController Surname = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController mobileNo = TextEditingController();
  final TextEditingController addressHouse = TextEditingController();
  final TextEditingController Pincode = TextEditingController();
  final TextEditingController State = TextEditingController();
  final TextEditingController TownCity = TextEditingController();

  Future<void> saveAddress() async {
    try {
      String? userId = await prefsManager.getUserId();
      if (userId == null) {
        print('User ID is null');
        return;
      }
      print('userId $userId');
      final isEditing = widget.address != null;
      final addressId = isEditing ? widget.address!.addressId : 'NA';

      await Api().saveAddressDetails(
        userId: userId,
        addressId: addressId,
        mobileNo: mobileNo.text,
        address: addressHouse.text,
        pincode: Pincode.text,
        city: TownCity.text,
        state: State.text,
        firstName: Name.text,
        lastName: Surname.text,
        email: email.text,
      );
      _showSnackBar(isEditing ? 'Address updated successfully' : 'Address saved successfully');
      _clearForm();
      widget.onSaveSuccess();
      Navigator.pop(context);
    } catch (e) {
      _showSnackBar('Failed to save address: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppFonts.textTheme.bodyMedium
        ),
        backgroundColor: AppColors.myThemeColor,
      ),
    );
  }

  @override
  void dispose() {
    Name.dispose();
    Surname.dispose();
    email.dispose();
    mobileNo.dispose();
    addressHouse.dispose();
    Pincode.dispose();
    State.dispose();
    TownCity.dispose();
    super.dispose();
  }

  void _clearForm() {
    _formKey.currentState?.reset(); // This resets the form state
    Name.clear();
    Surname.clear();
    email.clear();
    mobileNo.clear();
    addressHouse.clear();
    Pincode.clear();
    State.clear();
    TownCity.clear();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.address != null;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.myThemeColor,
        title: Text(isEditing ? 'Update Address': 'Add Address' , style: AppFonts.textTheme.titleLarge),
        iconTheme: IconThemeData(color: AppColors.lightWhiteBg, size: 22),
      ),
      body: SingleChildScrollView(
        child: Container(
          // color: Colors.grey[50],
          width: double.infinity,
          padding: const EdgeInsets.all(10.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            elevation: 1,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    _buildTextFormField(
                      label: 'Name',
                      icon: Icons.perm_identity_outlined,
                      controller: Name,
                      isRequired: true,
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      controller: Surname,
                      label: 'Surname',
                      icon: Icons.perm_contact_cal_outlined,
                      isRequired: true,
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      label: 'Email',
                      icon: Icons.email_outlined,
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      isRequired: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                            .hasMatch(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      label: 'Mobile No',
                      icon: Icons.phone,
                      controller: mobileNo,
                      isRequired: true,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your mobile number';
                        } else if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                          return 'Please enter a valid 10-digit mobile number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      controller: addressHouse,
                      label: 'Flat, House No., Building, Company, Apartment',
                      icon: Icons.location_on_outlined,
                      isRequired: true,
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      controller: TownCity,
                      label: 'Town/City',
                      icon: Icons.location_city,
                      isRequired: true,
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      controller: State,
                      label: 'State',
                      icon: Icons.map,
                      isRequired: true,
                    ),
                    SizedBox(height: 12),
                    _buildTextFormField(
                      controller: Pincode,
                      label: 'Pincode',
                      icon: Icons.pin_drop,
                      keyboardType: TextInputType.number,
                      isRequired: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your pincode';
                        } else if (!RegExp(r'^[0-9]{6}$').hasMatch(value)) {
                          return 'Please enter a valid 6-digit pincode';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          saveAddress();
                        }
                      },
                      child: Text(
                        isEditing ? 'Update Address' : 'Add Address',
                        style: GoogleFonts.labrada(
                            color: AppColors.lightWhiteBg, fontSize: 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.myThemeColor,
                        minimumSize: Size(double.infinity, 38),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool isRequired = true, // Optional parameter to check if the field is required
    String? Function(String?)? validator, // Custom validator function
  }) {
    return TextFormField(
      keyboardType: keyboardType,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppFonts.textTheme.labelLarge,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        prefixIcon: Icon(icon),
      ),
      validator: validator ??
          (value) {
            if (isRequired && (value == null || value.isEmpty)) {
              return 'This field is required';
            }
            return null;
          },
    );
  }
}
