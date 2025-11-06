import 'package:ecommerce/APPFont/appFont.dart';
import 'package:ecommerce/widgets/Servies/sub_Service_list_top.dart';
import 'package:flutter/material.dart';
import '../../Colors/app_colors.dart';
import '../../models/SubServicesDetailsModal.dart';
import '../../models/subServicesModal.dart';
import '../../utils/api.dart';
import 'SubserviceDelExpanded.dart';

class ServicesDetails extends StatefulWidget {
  final String serviceName;
  final String serviceImage;
  final String serviceId;

  const ServicesDetails({
    required this.serviceName,
    required this.serviceImage,
    required this.serviceId,
  });

  @override
  _ServicesDetailsState createState() => _ServicesDetailsState();
}

class _ServicesDetailsState extends State<ServicesDetails> {
  SubServiceData? _selectedSubService;
  late Future<SubServiceResponse> _subServicesFuture;
  late Future<SubServicesDetails> _subServiceDetailsFuture;

  @override
  void initState() {
    super.initState();
    _subServicesFuture = Api().getSubServices(MainServiceId: widget.serviceId);
    _loadAllServices();
  }

/////////////////////////////////////////////////////////////// load all main service
  void _loadAllServices() {
    setState(() {
      _subServiceDetailsFuture = Api().showAllServicesDetails(MainServiceId: widget.serviceId);
    });
    _subServiceDetailsFuture.then((response) {}).catchError((error) {
      print("Error in API call: $error");
    });
  }

/////////////////////////////////////////////////////////////////// get load service details
  void _onSubServiceSelected(SubServiceData subService) {
    setState(() {
      _selectedSubService = subService;
      _subServiceDetailsFuture = Api().getSubServicesDetails(subServiceId: subService.subServiceId);
    });
  }

///////////////////////////////////////////////////////////////////////
  void _onFloatingActionButtonPressed(BuildContext context) {
    print("FloatingActionButton Pressed");
    _showComingSoonDialog(context);
  }

  void _showComingSoonDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Notice'),
          content: Text('Coming soon'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                //Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.myThemeColor,
          title:  Text(widget.serviceName, style: AppFonts.textTheme.titleLarge),
          iconTheme: const IconThemeData(color: AppColors.lightWhiteBg, size: 22),
        ),

        body: FutureBuilder<SubServiceResponse>(
          future: _subServicesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.subServiceDataList.isEmpty) {
              return const Center(child: Text('No SubServices data available'));
            } else {
              final response = snapshot.data!;
              return Column(
                children: [
                  Sub_service_list(
                    subServicesResponse: response,
                    selectedSubService: _selectedSubService,
                    onSubServiceSelected: _onSubServiceSelected,
                    onTab: _loadAllServices,
                  ),

                  Expanded(
                    child: FutureBuilder<SubServicesDetails>(
                      future: _subServiceDetailsFuture,
                      builder: (context, detailsSnapshot) {
                        if (detailsSnapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (detailsSnapshot.hasError) {
                          return Center(child: Text('Error: ${detailsSnapshot.error}'));
                        } else if (!detailsSnapshot.hasData || detailsSnapshot.data!.serviceDataList.isEmpty) {
                          return const Center(
                              child: Text('No details available'));
                        } else {
                          return SubServiceExapnded(details: detailsSnapshot.data!);
                        }
                      },
                    ),
                  ),
                ],
              );
            }
          },
        ),

        floatingActionButton: FloatingActionButton.small(
          onPressed: () => _onFloatingActionButtonPressed(context),
          backgroundColor: AppColors.blue,
          child: Icon(
            Icons.add,
            color: AppColors.lightWhiteBg,
          ),
        ),
      ),
    );
  }
}
