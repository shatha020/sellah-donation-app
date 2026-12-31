import 'package:donate_app/core/models/request_model.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:donate_app/core/widgets/custom_textform_widget.dart';
import 'package:donate_app/features/charity/screen/add_request_donation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utill/color_resources.dart';
import '../controller/request_donation_controller.dart';
import '../widgets/donation_card_widget.dart';

class RequestDonationScreen extends StatefulWidget {
  const RequestDonationScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CompactDonationScreenState createState() => _CompactDonationScreenState();
}

class _CompactDonationScreenState extends State<RequestDonationScreen> {

 

  

  @override
  Widget build(BuildContext context) {
     Get.put(RequestDonationController());
 
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: CustomAppBarWidget(
        title: 'إدارة التبرعات',
        isShowAction: true,
        isCenterTitle: true,
        onPressedIconAdd: () {
          Get.to(() => const AddDonationRequestScreen( ));
        },
      ),
      body: GetBuilder<RequestDonationController>(
      
        builder: (controller) {
          return controller.isLoading ? const CustomLoadingIndicator() :
          Column(
            children: [
              _buildSearchFilterBar(context),
              _buildStatusToggle(),
              Expanded(
                child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 0),
                 itemCount: controller.filteredDonations.length,
                itemBuilder: (context, index) {  
                  RequestDonationModel donation = controller.filteredDonations[index];
                  return DonationCardWidget(requestDonation: donation );},
                  ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatusToggle() {
       RequestDonationController controller=Get.find();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
           _buildStatusButton(controller, 'All',!controller.showActiveDonations.value), 
          _buildStatusButton(controller, 'Open',!controller.showActiveDonations.value),
          _buildStatusButton(controller, 'Cloused', !controller.showActiveDonations.value),
        ],
      ),
    );
  }

  Widget _buildStatusButton(RequestDonationController controller, String label, bool isActive,) {
     final isSelected = controller.statusDonations == label;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Material(
          borderRadius: BorderRadius.circular(8),
          color: isSelected
              ? ColorResources.primaryColor
              : Colors.white,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => setState(() {
              controller.statusDonations=label;

              //controller.showActiveDonations.value== isActive;
            }),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              alignment: Alignment.center,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color:isSelected
                      ? Colors.white
                      : Colors.grey[600],
             
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchFilterBar(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: GetBuilder<RequestDonationController>(
              builder: (controller) {
                return CustomTextformWidget(
                  controller: controller.searchController,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.search_outlined),
                  hintText: 'ابحث عن تبرع...',
                  isMagin: false,
                  height: 40,
                  onChanged: (value) {
                    controller.onChange(value);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
