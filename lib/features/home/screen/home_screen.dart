import 'package:donate_app/core/storage/app_storage.dart';
import 'package:donate_app/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_appbar_widget.dart';
import '../../bigpartners/screen/big_partners_screen.dart';
import '../../charity/controller/request_donation_controller.dart';
import '../../charity_organizations_screen.dart';
import '../widgets/additional_ideas_list_widget.dart';
import '../widgets/categories_horizontal_list_widget.dart';
import '../widgets/donation_feature_card_widget.dart';
import '../widgets/donation_opportunities_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = screenWidth * 0.45; // 45% من عرض الشاشة
    final cardHeight = cardWidth * 0.6; // نسبة العرض إلى الارتفاع
    Get.put(HomeController());
    RequestDonationController controller=Get.put(RequestDonationController());

    return Scaffold(
      appBar:  CustomAppBarWidget( isHome: true, title: AppStorage.getUserName() ?? "User",),
      body: RefreshIndicator(
        onRefresh: () async {
        await  controller.fetchDonations();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 25),
              // 
              Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                width: screenWidth,
                // height: 70,
                decoration:  BoxDecoration(
                 color: Theme.of(context).primaryColor,
                 borderRadius: BorderRadius.circular(8)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text("Jenx Balance",
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text("\$ 200.00",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16
                          ),
                        ),

                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      onPressed: (){},
                      child:Text(
                        "Top Up",
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 15),

              const CategoriesHorizontalListWidget(),

              const SizedBox(height: 30),
              const DonationOpportunitiesListWidget(),
              const SizedBox(height: 20),

              const AdditionalIdeasListWidget(),
              const SizedBox(height: 15),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  DonationFeatureCardWidget(
                    width: cardWidth,
                    height: cardHeight,
                    icon: Icons.apartment_outlined,
                    title: "charitable_associations".tr,
                    onTap: () {
                      Get.to(()=>  const ElegantHorizontalCharityDesign());
                    },
                  ),
                  DonationFeatureCardWidget(
                    width: cardWidth,
                    height: cardHeight,
                    icon: Icons.handshake_outlined,
                    title: "good_partners".tr,
                    onTap: () {
                      Get.to(()=> const BigPartnersScreen());
                    },
                  ),
                ],
              ),
             

   

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}