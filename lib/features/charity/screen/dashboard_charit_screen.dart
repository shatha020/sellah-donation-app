import 'package:donate_app/core/storage/app_storage.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:donate_app/core/widgets/custom_textform_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes.dart';
import '../../../utill/color_resources.dart';
import '../../notifications_screen.dart';
import '../controller/dashboard_charit_controller.dart';
import 'received_donations_screen.dart';
class DashboardCharitScreen extends StatelessWidget {
  const DashboardCharitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    DashboardCharitController charitController = Get.put(DashboardCharitController());
  
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body:   Obx(
        () {
          if (charitController.isLoading.value) {
            return const CustomLoadingIndicator();
          }
          return CustomScrollView(
          slivers:   [
            SliverAppBar(
              title: const Text('الجمعية الخيرية'),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.login_outlined,color: Color.fromARGB(255, 0, 0, 0),),
                  onPressed: () {
                    Get.offNamedUntil(Routes.loginScreen, (route) => false);
                    AppStorage.clearUser();
                  },
                ),
                IconButton(
                  icon: const Badge(
                    label: Text('3',style: TextStyle(color: Colors.white),),
                    child: Icon(Icons.notifications_outlined),
                  ),
                  onPressed: () async{
                    Get.to(()=> const NotificationsScreen());
                  },
                ),
                
              ],
              floating: true,
              snap: true,
            ),
            
            
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child:CustomTextformWidget(
                  height:45 ,
                  isInputBorder: false,
                  hintText: 'ابحث عن تبرع أو متبرع...',
                  prefixIcon: const Icon(Icons.search),
                  isFilled: true,
                  fillColor: Colors.white,
                  onChanged: (value) {},
                )
              ),
            ),
            
            
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.1,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                delegate: SliverChildBuilderDelegate(

                  (context, index) {
                    final countRequsets=charitController.allRequestDonationModel.length;
                    final countDonations=charitController.allDonationsModel.length;

                    return _buildDashboardCard(
                    
                    context,
                    title: ["تبرعات مطلوبة", "تبرعات واردة"][index],
                    icon: [Icons.request_page, Icons.inventory_2][index],
                    value: [countRequsets.toString(), countDonations.toString()][index],
                    color: [Theme.of(context).primaryColor,ColorResources.accentColor][index],
                    onTap: [ (){   
                      // Navigate to the required donations screen
                      Get.toNamed(Routes.requestDonationScreen);
                    },(){
                         Get.to(() =>  const IncomingDonationsScreen());
                    }]
                    [index]
                          
                  );
                  },
                  childCount: 2,
                ),
              ),
            ),
            if(charitController.allRequestDonationModel.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.only(top: 16,left: 10, right: 10),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(context, title: "آخر التبرعات المطلوبة"),
              ),
            ),
            
            SliverToBoxAdapter(
              child: SizedBox(
                height: 240, // ارتفاع معدل لمنع التجاوز
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: charitController.allRequestDonationModel.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, index) {
                    final request = charitController.allRequestDonationModel[index];
                    final progress = charitController.getDonationProgressForRequest(request.requestId ??'');
                    return SizedBox(
                    width: 250,
                    child: _buildDonationCard(
                      context,
                      title:  request.title ??  "",
                      progress:progress,
                      target: '${request.quantity} قطعة ',
                    ),
                  );
                  },
                ),
              ),
            ),
        
            if(charitController.allDonationsModel.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.only(top: 16,left: 10, right: 10),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(context, title: "آخر التبرعات الواردة"),
              ),
            ),
            
            SliverToBoxAdapter(
              child: SizedBox(
                height: 280, // ارتفاع معدل لمنع التجاوز
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount:charitController.allDonationsModel.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, index) {
                    final donations = charitController.allDonationsModel[index];

                    return SizedBox(
                    width: 250,
                    child: _buildReceivedDonationCard(
                      context,
                      title: donations.itemName ??'' ,
                      status: ["مكتمل", "مكتمل", "قيد التوزيع"][index],
                      count: donations.itemCount.toString(),
                    ),
                  );
                  },
                ),
              ),
            ),
          ],
        );
        },
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required void Function()? onTap,
    required String title,
    required IconData icon,
    required String value,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color),
              ),
              const Spacer(),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, {required String title}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text("عرض الكل"),
          ),
        ],
      ),
    );
  }

  Widget _buildDonationCard(
    BuildContext context, {
    required String title,
    required double progress,
    required String target,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 120, // ارتفاع معدل
                color: Colors.grey[200],
                child: Center(
                  child: Icon(
                    Icons.volunteer_activism,
                    size: 40,
                    color: Colors.grey[500],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              "مطلوب: $target",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceivedDonationCard(
    BuildContext context, {
    required String title,
    required String status,
    required String count,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 120, // ارتفاع معدل
                color: Colors.grey[200],
                child: Center(
                  child: Icon(
                    Icons.card_giftcard,
                    size: 40,
                    color: Colors.grey[500],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              "تم استلام: $count",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: status == "مكتمل" ? Colors.green[50] : Colors.orange[50],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: status == "مكتمل" ? Colors.green[800] : Colors.orange[800],
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}