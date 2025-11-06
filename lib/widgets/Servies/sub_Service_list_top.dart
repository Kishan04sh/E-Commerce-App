import 'package:ecommerce/models/subServicesModal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Colors/app_colors.dart';
import '../../constant/constant.dart';

class Sub_service_list extends StatelessWidget {
  final SubServiceResponse subServicesResponse;
  final Function(SubServiceData) onSubServiceSelected;
  final SubServiceData? selectedSubService;
  final VoidCallback onTab;

  const Sub_service_list({
    required this.subServicesResponse,
    required this.onSubServiceSelected,
    required this.selectedSubService,
    required this.onTab,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          /////////////////////////////////////////// satanic  container
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: GestureDetector(
                    onTap: onTab,
                    child: Column(
                      children: [

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5.0,),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.lightred,
                                width: 1.0, // Change the width as per your need
                              ),
                            ),
                            child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 29,
                                child: Icon(Icons.image, size: 25, color: Colors.redAccent)),
                          ),
                        ),

                        SizedBox(height: 2),

                        Text(
                          'All Services',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.labrada(
                              fontSize: 10, fontWeight: FontWeight.w600),
                        ),

                      ],
                    ),
                  ),
                ),

///////////////////////////////////////////////////////////////// on tab to load webservices details
                SizedBox(width: 2),

                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: subServicesResponse.subServiceDataList.length,
                    itemBuilder: (context, index) {
                    final subService = subServicesResponse.subServiceDataList[index];
                    final isSelected = subService == selectedSubService;
                      return GestureDetector(
                          onTap: () => onSubServiceSelected(subService),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected ? AppColors.red : AppColors.lightred,
                                    width: 1.0, // Change the width as per your need
                                  ),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 29,
                                  child: subService.image.isNotEmpty
                                      ? Image.network(
                                    '${Constants().apiUrl}${subService.image}',
                                    width: 42,
                                    height: 42,
                                    errorBuilder:
                                        (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.image,
                                        size: 20,
                                        color: Colors.grey,
                                      );
                                    },
                                  )
                                      : const Icon(Icons.image_not_supported,
                                      size: 40),
                                ),
                              ),

                              SizedBox(height: 2),

                              Text(
                                subService.name,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.labrada(
                                    fontSize: 10, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      );

  }
}
