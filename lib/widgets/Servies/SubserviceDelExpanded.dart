import 'package:ecommerce/models/SubServicesDetailsModal.dart';
import 'package:flutter/material.dart';
import '../../APPFont/appFont.dart';
import '../../Colors/app_colors.dart';
import '../../constant/constant.dart';

class SubServiceExapnded extends StatelessWidget {
  final SubServicesDetails details;
  const SubServiceExapnded ({super.key, required this.details });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      itemCount: details.serviceDataList.length,
      itemBuilder: (context, index) {
        final subService = details.serviceDataList[index];
        return Card(
          child: ExpansionTile(
            backgroundColor: Colors.white,
            collapsedBackgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.white70),
              borderRadius: BorderRadius.circular(10),
            ),
            collapsedShape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.white60),
              borderRadius: BorderRadius.circular(10),
            ),
            title: Row(
              children: [
                Icon(
                  Icons.work,
                  size: 20,
                  color: AppColors.blue,
                ),

                SizedBox(width: 8), // Space between icon and text

                Text(
                  '${subService.subServiceName} ',
                  style: AppFonts.textTheme.labelLarge,
                  overflow: TextOverflow.ellipsis, // Handle overflow if text is too long
                ),

                SizedBox(width: 8), // Space between icon and text

                Text(
                  '${subService.name}',
                  style: AppFonts.textTheme.labelLarge,
                  overflow: TextOverflow.ellipsis, // Handle overflow if text is too long
                ),
              ],
            ),
            subtitle: Row(
              children: [
                Icon(
                  Icons.phone,
                  size: 16,
                  color: AppColors.myThemeColor,
                ),
                SizedBox(width: 4),
                Text(
                    '${subService.mobile}',
                    style: AppFonts.textTheme.labelLarge
                ),
                SizedBox(width: 16),
                Icon(
                  Icons.location_city,
                  size: 16,
                  color: AppColors.red,
                ),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '${subService.city}',
                    style: AppFonts.textTheme.labelLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subService.subServiceImage.isNotEmpty)
                      Center(
                        child: CircleAvatar(
                          radius: 70,
                          child: Image.network(
                            '${Constants().apiUrl}${subService.subServiceImage}',
                            width: 100,
                            height: 100,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.image,
                                size: 20,
                                color: Colors.grey,
                              );
                            },
                          ),
                        ),
                      ),

                    SizedBox(height: 10),

                    _buildDetailRow('Sub-ServiceID', subService.subServiceId),
                    _buildDetailRow('Name', subService.name),
                    _buildDetailRow('Contact', subService.mobile),
                    _buildDetailRow('Email', subService.email),
                    _buildDetailRow('Address', subService.address),
                    _buildDetailRow('City', subService.city),
                    _buildDetailRow('State', subService.state),

                    if (subService.attributeDataList.isNotEmpty)
                      ...subService.attributeDataList.map((attribute) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  '${attribute.name}: ${attribute.value}',
                                  style: AppFonts.textTheme.labelSmall
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }



Widget _buildDetailRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Text(
        '$title: $value',
        style: AppFonts.textTheme.labelSmall
    ),
  );
}
}