import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:donate_app/features/donation/screen/donation_detels.dart';
import 'package:donate_app/features/home/controller/home_controller.dart';
import 'package:donate_app/utill/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // تم الاحتفاظ به من الكود المقدم
// لاستخدام تنسيق العملة

// افتراض وجود هذا الويدجت في المسار المحدد
import '../../../core/models/donation_model.dart';
import '../../../core/models/request_model.dart';
import '../../../core/storage/app_storage.dart';
import '../../../core/widgets/custom_button_widget.dart';
import '../../donation_form_screen.dart';
import '../../home/widgets/donation_opportunities_list_widget.dart';

// --- نموذج البيانات: مع إضافة تكلفة الوحدة التقديرية ---

// --- الشاشة الرئيسية ---
class DonationScreens extends StatefulWidget {
  final String? select;

  const DonationScreens({super.key, this.select});

  @override
  State<DonationScreens> createState() =>
      _DonationScreensState(); // استخدام اسم الحالة الأصلي
}

class _DonationScreensState extends State<DonationScreens> {
  HomeController homeController=Get.find();
  // استخدام اسم الحالة الأصلي
  String _selectedFilter =  'الكل';
  final List<String> _filters = [
    'الكل',
    'مال',
    'ملابس',
    'طعام',
    'أثاث',
    'أجهزة',
    'تطوع'
  ];


  List<RequestDonationModel> get _filteredNeeds {
    if (_selectedFilter == 'الكل') return homeController.allRequestDonationModel;

    String type = '';
    switch (_selectedFilter) {
      case 'مال':
        type = 'مال';
        break;
      case 'ملابس':
        type = 'ملابس';
        break;
      case 'طعام':
        type = 'طعام';
        break;
      case 'أثاث':
        type = 'أثاث';
        break;
      case 'أجهزة':
        type = 'أجهزة';
        break;
      case 'تطوع':
        type = 'تطوع';
        break;
    }
    return homeController.allRequestDonationModel.where((item) => item.category == type).toList();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _selectedFilter=widget.select ?? 'الكل';
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar:  CustomAppBarWidget(
        title: "فرص العطاء المتاحة",
        isShowBorder: true,
        // isCenterTitle: true,
        icon: Icons.search_outlined,
        isShowAction: true,
        onPressedIconAdd: () {
          
        },
      ),
      body: Column(
        children: [
          // Header Section
          
          // Padding(
          //   padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       const Text("فرص العطاء المتاحة", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          //       Row(
          //         children: [
          //           IconButton(onPressed: () {}, icon: const Icon(Icons.search_outlined)),
          //           IconButton( onPressed: () {},  icon: const Icon(Icons.filter_list_outlined)),
          //         ],
          //       ),
          //     ],
          //   ),
          // ),
      
          // Filter Chips (استخدام التصميم من الكود المقدم)
          SizedBox(
            height: 30,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16), 
              itemCount: _filters.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilter = filter;
                    });
                  },
                  child: Container(
                     padding: const EdgeInsets.symmetric(horizontal: 10), 
                    margin: const EdgeInsets.only(left: 12, right: 12),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                            width: 2,
                            color: _selectedFilter == filter
                                ? Colors.black
                                : Colors.transparent),
                      ),
                    ),
                    child: Text(filter,textAlign: TextAlign.center),
                  ),
                );
              },
            ),
          ),
          Container(  width: double.infinity, color: Colors.grey[500], height: 0.5),
          const SizedBox(height: 7),
          // Needs List
          Expanded(
            child: GetBuilder<HomeController>(
              builder: (controller) {
      
                if(controller.isLoading){
                  return const CustomLoadingIndicator();
                }
                return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                itemCount: _filteredNeeds.length,
                itemBuilder: (context, index) {
                  final need = _filteredNeeds[index];
                   final String? id =need.requestId;
                   print("::::::::::::::::::::ff:::::::::${ controller.getDonationProgressForRequest(need.requestId!)}");
              
                  return _buildNeedCardDispatcher(
                    need,
                    controller.getDonationProgressForRequest(need.requestId!),
                    controller.count.toString() ,
                    );
                },
              );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- الموزع: يختار أي دالة بناء كارت ستُستدعى ---
  Widget _buildNeedCardDispatcher(RequestDonationModel need, double? progress,String?  receivedcount) {
   print("progress   $progress");
    switch (need.category) {
      case 'مال':
        return _buildStatckNameCharityAndImage(need: need,progress: progress, receivedcount: receivedcount);
      case 'ملابس':
      return _buildStatckNameCharityAndImage(need: need,progress: progress,receivedcount: receivedcount);
      case 'food':
        return _buildStatckNameCharityAndImage(need: need,progress: progress,receivedcount: receivedcount);
      case 'furniture':
        return _buildStatckNameCharityAndImage(need: need,progress: progress,receivedcount: receivedcount);
      case 'electronics':
        return _buildStatckNameCharityAndImage(need: need,progress: progress,receivedcount: receivedcount);
      default:
        return _buildStatckNameCharityAndImage(need:need);
      
    }
  }
  Widget  _buildStatckNameCharityAndImage({
 RequestDonationModel? need,
 double? progress,
 String?  receivedcount
}){
  final type=need!.category;
  // print(progress)
   const Color progressColor = Colors.purple; // أو Color(0xFF...)
    final Color progressBackgroundColor = Colors.grey[300]!;
    print(";;;;;;;;;;;;;;;;d;$progress;;;;;;;;;;;;;;;;;;;");
    return GestureDetector(
      onTap: () {
          Get.to(()=>  DonationDetelesScreen(
          donationModel: need,
          progress: progress,
          receivedcount: receivedcount,
        ));
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${need.nameCharity} - ${need.location}",
                style: TextStyle(fontSize: 12,  color: Colors.grey[600], fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Stack(
                children: [
                  
                  Container(
                    height: 150, width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey[200],
                  ),
                  child: need.pathImage != null? Image.network(need.pathImage!,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ): const SizedBox.shrink(),
                ),
                  Positioned(
                    bottom: 8,left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric( horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(  color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        type ?? '',  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      
                      children: [
                         const SizedBox(height: 12),
                         Text(need.title??'', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if(type=='furniture'|| type=='electronics')
                            Icon( type=='furniture'?  Icons.description_outlined: Icons.memory, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Flexible(child: Text(need.description??'',  style: TextStyle(fontSize: 13, color: Colors.grey[700]),overflow: TextOverflow.clip,maxLines: 2,))
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 60.0, // حجم ثابت للمؤشر الدائري
                    height: 70.0,
                    child: Stack( // نستخدم Stack لوضع النص فوق المؤشر
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: progress == null ? 0 : (progress >= 1.0 ? 1 : (progress < 0 ? 0 : progress)),// قيمة التقدم (0.0 إلى 1.0)
                          strokeWidth: 4.0, // سمك خط المؤشر
                          backgroundColor: progressBackgroundColor, // لون الخلفية للدائرة
                          valueColor: const AlwaysStoppedAnimation<Color>(progressColor), // لون التقدم
                        ),
                        // نص النسبة المئوية في المنتصف
                        Text(
                          '${(((progress ??0)>1?1:(progress??0))* 100).toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontSize: 10.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54, // لون النص داخل الدائرة
                          ),
                        ),
                      ],
                    ),
                    ),
                  
                ],
              ),
        
              const SizedBox(height: 8),
          
            
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded( child: _buildItemQuantityAndCost(
                    quant: need.quantity.toString(),
                    found: receivedcount,
                   unitLabel:  "قطعة",
                   )),
                  Expanded( child: CustomButtonWidget(text: "donate".tr,
                   onPressed: () async{
                      if (need.category == "مال") {
                      
                        {
                          // إنشاء نموذج التبرع
                            DonationModel newDonation = DonationModel(
                              charityId: need.charityId,
                              requestId: need.requestId,
                              userId: AppStorage.getUserId(),
                              amount: 100,
                              category: need.category,
                              itemImageUrl: need.pathImage,
                              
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
                          }
                        } else {
                          Get.to(() =>  DonationFormScreen(
                            donationModel:need ,
                            
                          ));
                        }
      
                  })),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  // --- دوال بناء الكروت المعدلة ---

  // // دالة مساعدة لعرض الكمية والتكلفة للأنواع العينية
  Widget _buildItemQuantityAndCost({String? found,  String? quant,  String? unitLabel}) {
    // final currencyFormatter = NumberFormat.currency(locale: 'ar_SA', symbol: 'ر.س');
    final value=(num.tryParse(found ?? '0') ?? 0) > (num.tryParse(quant ?? '1') ?? 0)
        ? quant
        : ((num.tryParse(quant ?? '1') ?? 0) - (num.tryParse(found ?? '0') ?? 0));
    return Padding(
      padding: const EdgeInsets.symmetric( horizontal: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('تم الدعم', style: TextStyle(fontSize: 14, color: Colors.grey)),
              Text('$found $unitLabel', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('الباقي', style: TextStyle(fontSize: 14, color: Colors.grey)),
              Text( '$value', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  // دالة بناء كارت التطوع
  // Widget _buildVolunteerNeedCard(RequestDonationModel need) {
  //   return Card(
  //     margin: const EdgeInsets.only(bottom: 16),
  //     elevation: 2,
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     child: Padding(
  //       padding: const EdgeInsets.all(12.0),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text("${need.nameCharity} - ${need.location}",
  //               style: TextStyle(
  //                   fontSize: 12,
  //                   color: Colors.grey[600],
  //                   fontWeight: FontWeight.w500),
  //               overflow: TextOverflow.ellipsis),
  //           const SizedBox(height: 8),
  //           Container(
  //             /* ... أيقونة التطوع ... */ height: 120,
  //             width: double.infinity,
  //             decoration: BoxDecoration(
  //               borderRadius: BorderRadius.circular(8),
  //               color: Colors.teal[50],
  //             ),
  //             child:
  //                 Icon(Icons.people_alt_outlined, size: 50, color: Colors.teal),
  //           ),
  //           const SizedBox(height: 12),
  //           Text(need.title??'',
  //               style:
  //                   const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
  //           const SizedBox(height: 8),
  //           Text(need.description??'',
  //               style: TextStyle(fontSize: 13, color: Colors.grey[700])),
  //           const SizedBox(height: 6),
  //           if (need.requiredSkills.isNotEmpty)
  //             Row(
  //               /* ... المهارات ... */ crossAxisAlignment:
  //                   CrossAxisAlignment.start,
  //               children: [
  //                 Icon(Icons.task_alt, size: 16, color: Colors.grey[600]),
  //                 const SizedBox(width: 4),
  //                 Expanded(
  //                     child: Text("المهارات: ${need.requiredSkills.join(', ')}",
  //                         style: TextStyle(
  //                             fontSize: 12, color: Colors.grey[700]))),
  //               ],
  //             ),
  //           const SizedBox(height: 4),
  //           if (need.timeCommitment.isNotEmpty)
  //             Row(
  //               /* ... الوقت ... */ children: [
  //                 Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
  //                 const SizedBox(width: 4),
  //                 Expanded(
  //                     child: Text("الالتزام: ${need.timeCommitment}",
  //                         style: TextStyle(
  //                             fontSize: 12, color: Colors.grey[700]))),
  //               ],
  //             ),
  //           const SizedBox(height: 12),
  //           Align(
  //             alignment: Alignment.centerLeft,
  //             child: ElevatedButton.icon(
  //               icon: const Icon(Icons.handshake_outlined, size: 16),
  //               label: const Text('أرغب بالتطوع'),
  //               onPressed: () {},
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: Colors.teal,
  //                 foregroundColor: Colors.white,
  //                 shape: RoundedRectangleBorder(
  //                     borderRadius: BorderRadius.circular(8)),
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // دالة مساعدة لعرض معلومات المبلغ

} // نهاية الكلاس