import 'package:donate_app/core/models/donation_model.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../helpers/funcation.dart';
import '../controller/donation_controller.dart';
import 'donation_tracking_screen.dart';

class DonationRecordsScreen extends StatelessWidget {
  const DonationRecordsScreen({super.key});

 

  @override
  Widget build(BuildContext context) {
    DonationController controller=Get.put(DonationController());
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const CustomAppBarWidget(
        title: 'سجل تبرعاتي',
        isCenterTitle: true,
        // isShowAction: ,
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Expanded(
            child: Obx(
              () {
                if(controller.isLoading.value){
                  return  const CustomLoadingIndicator();
                }
                if(controller.allDonation.isEmpty){
                  
                  return const Center(
                    child: Text("لايوجد اي تبرعات",
                    style: TextStyle(fontSize: 20),
                    ),
                  );
                }
                return  ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.allDonation.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (_, index) => _buildDonationCard(controller.allDonation[index]),
              );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonationCard(DonationModel record) {
    return GestureDetector(
      onTap: () {
        Get.to(()=> DonationTrackingScreen(
          donationModel: record,
        ));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [ BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4),),],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20,top: 5),
              child: Text(
                record.charityName ?? '',
                style: const TextStyle(fontSize: 14),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // الصورة على اليمين
                if (record.itemImageUrl != null && record.itemImageUrl!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        record.itemImageUrl!,
                        width: 90,
                        height: 120,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            width: 90,
                            height: 120,
                            color: Colors.grey[200],
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 90,
                            height: 120,
                            color: Colors.grey[200],
                            child: const Icon(Icons.image, color: Colors.grey),
                          );
                        },
                      ),
                    ),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12, left: 12, bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                record.itemName ?? '',
                                style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
                                maxLines: 1,overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric( horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: Colors.grey[100],borderRadius: BorderRadius.circular(12)),
                              child: Text(record.category ?? '', style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // الصف الثاني: التاريخ والحالة
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 16, color: Colors.grey[500],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              DateFormat('yyyy/MM/dd').format(convertToDateTime(record.donationDate)),
                              style: TextStyle(  color: Colors.grey[600],  fontSize: 12),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _getStatusColor(record.status ?? '').withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _getStatusIcon(record.status ?? ''),
                                    size: 14,
                                    color: _getStatusColor(record.status??''),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    record.status ?? '',
                                    style: TextStyle(
                                      color: _getStatusColor(record.status ?? ''),
                                      fontSize: 12,  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // الصف الثالث: تفاصيل التبرع
                        if (record.category == 'مالي')
                          Text(
                            (record.amount??0).toString(),
                            style: const TextStyle( fontSize: 18,  fontWeight: FontWeight.bold),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'العناصر المتبرع بها:',
                                  style: TextStyle(color: Colors.grey[600],  fontSize: 12),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon( Icons.inventory,  size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${record.itemCount} × ${record.category}',
                                      style: const TextStyle(fontSize: 15,  fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'مكتمل':
        return const Color.fromRGBO(79, 51, 138, 1); // أخضر داكن
      case 'قيد الانتظار':
        return const Color.fromRGBO(230, 202, 179, 1); // برتقالي
      case 'ملغى':
        return const Color.fromRGBO(179, 70, 70, 1); // أحمر داكن
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'مكتمل':
        return Icons.check_circle_outline;
      case 'قيد التجهيز':
        return Icons.access_time;
      case 'ملغى':
        return Icons.cancel_outlined;
      default:
        return Icons.info_outline;
    }
  }
}
