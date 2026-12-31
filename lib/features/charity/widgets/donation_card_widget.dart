import 'package:donate_app/core/models/request_model.dart';
import 'package:donate_app/features/charity/screen/add_request_donation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/models/cuostom_text_and_icon_btn_widget.dart';
import '../controller/request_donation_controller.dart';

class DonationCardWidget extends GetView<RequestDonationController> {
  final RequestDonationModel requestDonation;
  final int? index;

  const DonationCardWidget({super.key, required this.requestDonation,this.index});

  @override
  Widget build(BuildContext context) {
       int receivedQuantity=0;
       double progress=0;
       final isMoney = requestDonation.category == 'مال';
       final unit = isMoney ? 'ريال' : '';

      final request = controller.allDonationModel.firstWhereOrNull((r) => r.requestId== requestDonation.requestId);
      if (!(request == null || request.quantity == 0)) {
        receivedQuantity =controller.allDonations
        .where((donation) => donation.requestId ==requestDonation.requestId)
        .fold(0, (sum, d) => sum + (d.itemCount ?? 0));
        progress = receivedQuantity / (request.quantity ?? 1);
      }


    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            if(requestDonation.pathImage != null)
              _bulidImageWidget( requestDonation.pathImage!),

            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          requestDonation.title?? '',
                          style: const TextStyle( fontWeight: FontWeight.bold,fontSize: 14),
                          maxLines: 1,  overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.grey[100],borderRadius: BorderRadius.circular(12)),
                        child: Text( requestDonation.category?? '', style: TextStyle(fontSize: 10,color: Colors.grey[600]),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // شريط التقدم
                  if(requestDonation.category!='مال')
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text( '${(progress * 100).toStringAsFixed(0)}%',  style:TextStyle(fontSize: 14,color: Theme.of(context).primaryColor) ),
                          Text(' $receivedQuantity/${requestDonation.quantity}', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value:progress,
                        backgroundColor: const Color(0xFFE2E8F0),
                        color:Theme.of(context).primaryColor,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('تم جمع $receivedQuantity $unit'),
                      Text(
                        'متبقي ${(requestDonation.quantity! - receivedQuantity)} $unit',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: CuostomTextAndIconBtnWidget(
                          icon: Icons.edit_outlined, txt: 'Edit', onTap: () { 
                            Get.to(()=> AddDonationRequestScreen(isEdit: true,  donationData: requestDonation));
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      GetBuilder<RequestDonationController>(
                        builder: (controller) => 
                       Expanded(
                          child: CuostomTextAndIconBtnWidget(
                            color: controller.statusDonations== "All"?Theme.of(context).primaryColor:null,
                            txt: requestDonation.status ?? 'Open', 
                            icon:requestDonation.status=="Open"? Icons.lock_open: Icons.lock_outline,
                              onTap: () {
                              String id= requestDonation.requestId!;
                              String newStatus = requestDonation.status!;
                              if(requestDonation.status=="Open"){
                                newStatus="Cloused";
                              }else{
                                  newStatus="Open";
                              } 
                              
                              controller.updateStatusDonation(id, newStatus);
                              
                        
                        
                           }),
                        ),
                      ),
                    ],
                  ),
                
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _bulidImageWidget(String pathImg) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        pathImg, width: 120,  height: 130,fit: BoxFit.cover
        ),
      );
    }
}