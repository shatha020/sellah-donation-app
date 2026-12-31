import 'package:donate_app/core/models/request_model.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:donate_app/features/donation/screen/donation_detels.dart';
import 'package:donate_app/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/title_widget.dart';
import '../../donation/screen/donations_screen.dart';
class DonationOpportunitiesListWidget extends GetView<HomeController> {
  const DonationOpportunitiesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TitleWidget(
            title: "donation_opportunities".tr,
            onTap: () {
              Get.to(()=> const DonationScreens(
              
              ));
            },
          ),
        ),
        SizedBox(
          height: 300,
          child: GetBuilder<HomeController>(
            builder: (controller) {
              if(controller.isLoading){
                return const CustomLoadingIndicator();
              }
              return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.allRequestDonationModel.length,
              itemBuilder: (context, index) {
              final String? id=controller.allRequestDonationModel[index].requestId;
              print( "::::::::::::::::::::::::${controller.getDonationProgressForRequest(id!)}");
                print(":::::::::::::::::::::::::::::${controller.allRequestDonationModel[index]}");
                return  Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: EnhancedDonationCard(
                     donation: controller.allRequestDonationModel[index],
                     progress: controller.getDonationProgressForRequest(id!),
                     receivedcount:controller.count.toString() ,
                  ),
                );
              },
            );

            },
          ),
        ),
      ],
    );
  }
}

class EnhancedDonationCard extends StatelessWidget{
 final RequestDonationModel donation;
 final double?  progress;
final String? receivedcount;
  const EnhancedDonationCard({
    super.key,
    required this.donation,
    this.progress,
    this.receivedcount,

   });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

  
    return InkWell(
      onTap: () {
        Get.to(()=>  DonationDetelesScreen(
          donationModel: donation,
          progress: progress,
          receivedcount: receivedcount,
        ));
      },
      child: Container(
        width: screenWidth-20,
        height: 150,
        padding: const EdgeInsets.all(14),
        decoration: _buildCardDecoration(),
        child: Column(
          children: [
            Stack(
              children: [
                // Image with Overlay
               
                Container(
                  height: 150,
                  width: screenWidth,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(8),
                      bottom: Radius.circular(8),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.4),
                      ],
                    ),
               
                  ),
                  child:donation.pathImage != null? Image.network(donation.pathImage!,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                  )
                  :const SizedBox.shrink(),
                ),

                // Zakat Badge
                Positioned(
                  top: 16,
                  right: 10,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(1, 121, 96, 1),
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child:  Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.verified, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          donation.category ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                     
                      ],
                    ),
                  ),
                ),
                // Progress Bar
              ],
            ),
             const SizedBox(height: 6.0), 
              FundraisingCampaignItem(
              title:donation.title ?? 'Help Avisa to Continue Her College Study on Stanford University',
              fundsCollected:receivedcount??'', // استخدم التنسيق كما في الصورة
              daysLeft: donation.quantity.toString(),
              progressPercent:  progress ?? 0,
            ),
            const SizedBox(height: 5),
            // Content Section
       
          ],
        ),
      ),
    );
  }

  BoxDecoration _buildCardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 16,
          spreadRadius: 2,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
  

  Widget buildAmountInfo({
    required String label,
    required String amount,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              amount,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ],
    );
  }

}
class FundraisingCampaignItem extends StatelessWidget {
  final String title;
  final String fundsCollected; // جعلناه String ليطابق الصورة
  final String daysLeft;
  final double progressPercent; // النسبة المئوية (0-100)

  const FundraisingCampaignItem({
    super.key,
    required this.title,
    required this.fundsCollected,
    required this.daysLeft,
    required this.progressPercent,
  });

  @override
  Widget build(BuildContext context) {
    // تحويل النسبة المئوية إلى قيمة بين 0.0 و 1.0 للمؤشر

    // الألوان المستخدمة (يمكن تعديلها لتطابق الصورة تمامًا)
    const Color detailColor = Colors.cyan; // أو Color(0xFF...)
    const Color progressColor = Colors.purple; // أو Color(0xFF...)
    final Color progressBackgroundColor = Colors.grey[300]!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // لمحاذاة العناصر من الأعلى
      children: [
       
        // --- قسم النصوص (اليسار) ---
        Expanded( // لجعل النصوص تأخذ المساحة المتاحة وتلتف إذا لزم الأمر
          child: Column(
            mainAxisSize: MainAxisSize.min, // لجعل العمود يأخذ أقل ارتفاع ممكن
            crossAxisAlignment: CrossAxisAlignment.start, // لمحاذاة النصوص لليسار
            children: [
              // العنوان
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15.0, // حجم الخط يمكن تعديله
                  fontWeight: FontWeight.bold, // يبدو الخط عريضًا في الصورة
                  color: Colors.black87,
                ),
                maxLines: 3, // حد أقصى لعدد الأسطر قبل ...
                overflow: TextOverflow.ellipsis, // لإظهار ... إذا كان النص أطول
              ),
              const SizedBox(height: 6.0), // مسافة بين العنوان والتفاصيل
    
              // تفاصيل التمويل والأيام المتبقية

                Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        text: 'Collected: ',
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: detailColor,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                           TextSpan(
                            text: fundsCollected , // collected amount
                            style: const TextStyle(
                              fontSize: 13.0,
                              color: detailColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const TextSpan(
                            text: ' | Remaining: ',
                            style: TextStyle(
                              fontSize: 13.0,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                           TextSpan(
                            text:  '${((num.tryParse(daysLeft) ?? 0) - (num.tryParse(fundsCollected) ?? 0))}', // remaining amount
                            style: const TextStyle(
                              fontSize: 13.0,
                              color: detailColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      softWrap: true,
                    ),
                  ],
                ),

            ],
          ),
        ),
        const SizedBox(width: 16.0), // مسافة بين النصوص ومؤشر التقدم
    
        // --- قسم مؤشر التقدم (اليمين) ---
        SizedBox(
          width: 55.0, // حجم ثابت للمؤشر الدائري
          height: 55.0,
          child: Stack( // نستخدم Stack لوضع النص فوق المؤشر
            alignment: Alignment.center,
            children: [
              // المؤشر الدائري
              CircularProgressIndicator(
                value: progressPercent, // قيمة التقدم (0.0 إلى 1.0)
                strokeWidth: 5.0, // سمك خط المؤشر
                backgroundColor: progressBackgroundColor, // لون الخلفية للدائرة
                valueColor: const AlwaysStoppedAnimation<Color>(progressColor), // لون التقدم
              ),
              // نص النسبة المئوية في المنتصف
              Text(
                '${(progressPercent * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54, // لون النص داخل الدائرة
                ),
              ),
            ],
          ),
        ),
      
      ],
    );
  }
}