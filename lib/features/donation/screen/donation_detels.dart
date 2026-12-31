import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/models/request_model.dart';
import 'package:donate_app/core/storage/app_storage.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/models/cuostom_text_and_icon_btn_widget.dart';
import '../../../core/models/donation_model.dart';
import '../../../core/widgets/custom_button_widget.dart';
import '../../donation_form_screen.dart';
import '../../home/widgets/donation_feature_card_widget.dart';
import '../widgets/card_detels_charity_widget.dart';
import '../widgets/donation_amount_field_widget.dart';
import '../widgets/progressbar_widget.dart';

class DonationDetelesScreen extends StatefulWidget {
  final RequestDonationModel donationModel;
  final double?  progress;
  final String? receivedcount;

  const DonationDetelesScreen({super.key,
   required this.donationModel,
   this.progress, this.receivedcount,

   });

  @override
  State createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationDetelesScreen> {
  bool donateForFamily = false;
  final Color primaryColor = const Color(0xFF01766F);
  bool _isExpanded = false;
// 'money', 'clothes', 'devices'

  // متغيرات لتخزين بيانات التبرع غير النقدي
  TextEditingController textEditingController=TextEditingController();
  final FocusNode _donationFocusNode = FocusNode();
  late  RequestDonationModel donationModel;

  @override
  void initState() {
    super.initState();
    _donationFocusNode.addListener(() {
      setState(() {}); // إعادة بناء الواجهة عند تغيير حالة التركيز
    });
  }

// في دالة dispose
  @override
  void dispose() {
    _donationFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    donationModel=widget.donationModel;
    String unit = donationModel.category == 'مال' ? 'ريال' : 'قطعة';
    final screenWidth = MediaQuery.sizeOf(context).width;

    final cardWidth = screenWidth * 0.45; // 45% من عرض الشاشة
    final cardHeight = cardWidth * 0.6; // نسبة العرض إلى الارتفاع

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F4),
      appBar: const CustomAppBarWidget(
        title: "تفاصيل التبرع",
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration( color: Colors.white, borderRadius: BorderRadius.circular(16), ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Stack(
                          children: [
                            // Image with Overlay
                            if(donationModel.pathImage!=null)
                            buildImageDetelsWidget( donationModel.pathImage!),
                            // Progress Bar
                            Positioned(
                              bottom: 0, left: 0,  right: 0,
                              child: ProgressBarWidget(
                                widthFactor: widget.progress ,
                                numberOfItems: ((widget.progress ?? 1) * 100).toInt(),
                                alignment: Get.locale?.languageCode == 'ar'
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                              ),
                            )
                          ],
                        ),
                      const SizedBox(height: 6),
                       SizedBox(
                          width: 90,
                          child: CuostomTextAndIconBtnWidget( isShowIcon: false, txt: donationModel.category),
                        ),

                        const SizedBox(height: 10),
                        // العنوان
                        Text(
                          donationModel.title ?? "الرحمن",
                         style: TextStyle( fontWeight: FontWeight.bold,  fontSize: 18, color: Colors.grey[800], ) 
                        ),
                        const SizedBox(height: 4),
                      
                        buildExpandableDescription(
                          donationModel.description,

                        ),
                        const SizedBox(height: 16),
                        if(donationModel.category=='مال')
                        CustomDonationAmountField(
                          focusNode: _donationFocusNode,
                          controller: textEditingController,
                        ),

                        const SizedBox(height: 16),

                        Container(
                          decoration: BoxDecoration( color: const Color.fromRGBO(243, 244, 246, 1),  borderRadius: BorderRadius.circular(4)),
                          padding: const EdgeInsets.symmetric(  horizontal: 12, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              buildAmountInfo(
                                label: 'collected'.tr,
                                amount: '${widget.receivedcount} $unit',
                                icon: Icons.check_circle_outline,
                                color: const Color.fromRGBO(1, 121, 96, 1),
                              ),
                              buildAmountInfo(
                                label: 'remaining'.tr,
                                amount: '${(donationModel.quantity! - (num.tryParse(widget.receivedcount ?? '0') ?? 0))} $unit',
                                icon: Icons.timelapse_outlined,
                                color: const Color(0xFFD32F2F),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // معلومات المكان والفئة والمستفيدين
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            const InfoItemWithIcon(
                              icon: Icons.volunteer_activism_outlined,
                              label: "30 مستفيد",
                            ),
                            Container(
                              height: 20,
                              width: 0.9,
                              color: Colors.grey[300],
                            ),
                            const InfoItemWithIcon(
                              icon: Icons.people_alt_outlined,
                              label: "المواطنون",
                              textAlign: TextAlign.center,
                            ),
                            Container(
                              height: 20,
                              width: 0.9,
                              color: Colors.grey[300],
                            ),
                            const InfoItemWithIcon(
                              icon: Icons.people_alt_outlined,
                              label: "الرياض",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const CardDetelsCharityWidget(),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      DonationFeatureCardWidget(
                        width: cardWidth,
                        height: cardHeight,
                        icon: Icons.apartment_outlined,
                        title: "40.0 الف زيارة".tr,
                        titleUp: "الزيارات",
                        isShow: true,
                      ),
                      DonationFeatureCardWidget(
                        width: cardWidth,
                        height: cardHeight,
                        icon: Icons.handshake_outlined,
                        titleUp: "عمليات التبرع".tr,
                        title: "40.0 الف عملية".tr,
                        isShow: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // الجزء السفلي للأزرار

          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: CustomButtonWidget(
              text: "donate".tr,
                  onPressed: () async {
                    if (donationModel.category == "مال") {
                      if (textEditingController.text.isNotEmpty) {
                        // إنشاء نموذج التبرع
                          DonationModel newDonation = DonationModel(
                            charityId: donationModel.charityId,
                            requestId: donationModel.requestId,
                            userId: AppStorage.getUserId(),
                            amount: double.tryParse(textEditingController.text),
                            category: donationModel.category,
                            itemImageUrl: donationModel.pathImage,
                            
                          );

                          try {
                            // حفظ التبرع في قاعدة البيانات
                            await FirebaseFirestore.instance
                                .collection('donations')
                                .add(newDonation.toMap());

                         
                          } catch (_) {
                            // print("حدث خطأ أثناء الإرسال: $e");
                            // تقدر تعرض رسالة للمستخدم هنا باستخدام Get.snackbar أو غيره
                          }
                        } else {
                          // عرض رسالة في حال كان الحقل فارغ
                          Get.snackbar("تنبيه", "الرجاء إدخال مبلغ التبرع");
                        }
                      } else {
                        // الانتقال إلى نموذج تبرع لأنواع أخرى (مثل طعام أو ملابس)
                        Get.to(() =>  DonationFormScreen(
                          donationModel:donationModel ,
                          
                        ));
                      }
                    },

              height: 40,
            ),
          ),
        ],
      ),
    );
  }

  GestureDetector buildExpandableDescription(String? txt) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Row(
        children: [
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: Colors.black54,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              txt ?? "يسعى المشروع إلى توزيع وجبات إفطار الصائمين على ضيوف الرحمن...",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              maxLines: _isExpanded ? 3 : 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildImageDetelsWidget(String pathImg) {
    return Container(
      height: 170,
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [ Colors.transparent,Colors.black.withOpacity(0.4)],
        ),
        image: DecorationImage(image: NetworkImage(pathImg),fit: BoxFit.cover,),
      ),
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
        const SizedBox(width: 8),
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

class InfoItemWithIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final TextAlign? textAlign;

  const InfoItemWithIcon({
    super.key,
    required this.icon,
    required this.label,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[700],
          ),
          textAlign: textAlign,
        ),
      ],
    );
  }
}
