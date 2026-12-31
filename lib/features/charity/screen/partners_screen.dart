// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../../core/widgets/custom_appbar_widget.dart';
// import '../../../core/widgets/custom_loadinglndicator_widget.dart';
// import '../../bigpartners/screen/big_partners_screen copy.dart';
// import '../controller/d.dart';

// class PartnersScreen extends StatelessWidget {
//   final PartnersController _controller = Get.put(PartnersController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBarWidget(
//         title: 'partners'.tr,
       
//       ),
//       body: Obx(() {
//         if (_controller.isLoading.value) {
//           return Center(child: CustomLoadingIndicator());
//         }
        
//         if (_controller.partners.isEmpty) {
//           return Center(child: Text('no_partners'.tr));
//         }

//         return Column(
//           children: [
//             _buildStatsCard(),
//             Expanded(
//               child: ListView.builder(
//                 padding: EdgeInsets.all(16),
//                 itemCount: _controller.filteredPartners.length,
//                 itemBuilder: (context, index) {
//                   return _buildPartnerCard(_controller.filteredPartners[index]);
//                 },
//               ),
//             ),
//           ],
//         );
//       }),
    
//     );
//   }

//   Widget _buildStatsCard() {
//     return Card(
//       margin: EdgeInsets.all(16),
//       child: Padding(
//         padding: EdgeInsets.all(16),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             _buildStatItem('total_partners'.tr, _controller.partners.length.toString()),
         
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatItem(String title, String value) {
//     return Column(
//       children: [
//         Text(title, style: TextStyle(color: Colors.grey)),
//         SizedBox(height: 4),
//         Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//       ],
//     );
//   }

//   Widget _buildPartnerCard(Partner partner) {
//     return Card(
//       margin: EdgeInsets.only(bottom: 16),
//       elevation: 3,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     partner.logo,
//                     width: 80,
//                     height: 80,
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) => Icon(Icons.business, size: 40),
//                   ),
//                 ),
//                 SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(partner.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       SizedBox(height: 4),
//                       Chip(
//                         label: Text(partner.type),
//                         backgroundColor: Colors.grey[200],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 12),
//             Text(partner.description??''),
//             SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('donation_type'.tr, style: TextStyle(color: Colors.grey)),
//                     Text(partner.donationType),
//                   ],
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('total_donations'.tr, style: TextStyle(color: Colors.grey)),
//                     Text('${partner.totalDonations.toStringAsFixed(2)} ر.س'),
//                   ],
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('operations'.tr, style: TextStyle(color: Colors.grey)),
//                     Text(partner.donationCount.toString()),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 12),
//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 icon: Icon(Icons.phone),
//                 label: Text('contact_partner'.tr),
//                 onPressed: () => _contactPartner(partner.contactInfo),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showFilterDialog() {
//     Get.dialog(
//       AlertDialog(
//         title: Text('filter_partners'.tr),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             RadioListTile(
//               title: Text('all_partners'.tr),
//               value: 'all_partners'.tr,
//               groupValue: _controller.selectedFilter.value,
//               onChanged: (value) => _controller.selectedFilter.value = value.toString(),
//             ),
//             RadioListTile(
//               title: Text('restaurants'.tr),
//               value: 'restaurants'.tr,
//               groupValue: _controller.selectedFilter.value,
//               onChanged: (value) => _controller.selectedFilter.value = value.toString(),
//             ),
//             RadioListTile(
//               title: Text('markets'.tr),
//               value: 'markets'.tr,
//               groupValue: _controller.selectedFilter.value,
//               onChanged: (value) => _controller.selectedFilter.value = value.toString(),
//             ),
//             RadioListTile(
//               title: Text('companies'.tr),
//               value: 'companies'.tr,
//               groupValue: _controller.selectedFilter.value,
//               onChanged: (value) => _controller.selectedFilter.value = value.toString(),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: Get.back,
//             child: Text('apply'.tr),
//           ),
//         ],
//       ),
//     );
//   }

//   void _contactPartner(String contactInfo) {
//     // تنفيذ اتصال أو فتح صفحة التواصل
//   }
// }