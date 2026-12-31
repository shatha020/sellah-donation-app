import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../donation/screen/donation_history_screen.dart';
import '../../donation/screen/donation_tracking_screen.dart';
import '../../settings/widgets/setting_card_widget.dart';
import 'add_donation_donor_screen.dart';

class DonationDonorScreen extends StatelessWidget {
  const DonationDonorScreen({super.key});
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarWidget(
        title: 'تبرعاتي',
        isCenterTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
        
            SettingCardWidgets(
              icon: Icons.credit_card_outlined,
              title: 'انشاء تبرع جديد'.tr,
              onTap: () {
                Get.to(() => const AddDonationDonorScreen());
              },
            ),
            SettingCardWidgets(
              icon: Icons.history,
              title: 'donation_history'.tr,
              onTap: () { Get.to(() =>  const DonationRecordsScreen());     
              },
            ),
          ],
        ),
      ),
    );
  }
}
