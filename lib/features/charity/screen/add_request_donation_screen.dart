import 'package:donate_app/core/models/request_model.dart';
import 'package:donate_app/core/widgets/custom_button_widget.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:donate_app/core/widgets/custom_textform_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_appbar_widget.dart';
import '../../../core/widgets/custom_card_select_image.dart';
import '../../../core/widgets/custom_dropdown_widget.dart';
import '../controller/add_request_donation_controller.dart';

class AddDonationRequestScreen extends StatefulWidget {
  final bool isEdit;
  final RequestDonationModel? donationData;

  const AddDonationRequestScreen({
    super.key,
    this.isEdit = false,
    this.donationData,
  });

  @override
  State<AddDonationRequestScreen> createState() => _AddDonationRequestScreenState();
}

class _AddDonationRequestScreenState extends State<AddDonationRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final controller = Get.put(AddRequestDonationController());


  final List<String> _categories = ['مال', 'ملابس', 'أثاث', 'أجهزة', 'أخرى'];
  final List<String> _statues = ['Open', 'Cloused'];
  

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.donationData != null) {
      final data = widget.donationData!;
      controller.initData(requestDonationModel: data );
      controller.selectedCategory = data.category ??    controller.selectedCategory;
    }
    
  }

  @override
  Widget build(BuildContext context) {
    // print(controller.isSelectImage);
    
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F4),
      appBar: CustomAppBarWidget(
        title: widget.isEdit ? 'تعديل التبرع' : 'إضافة تبرع مطلوب',
        isCenterTitle: true,
      ),
      body: Obx(
        () => controller.isLoading.value? const CustomLoadingIndicator():
          Column(
           children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(8),
                child: Form(
                  key: _formKey,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Column(
                      children: [
                        GetBuilder<AddRequestDonationController>(
                          builder: (controller) => 
                           CustomCardSelectImage(
                            isEdit: controller.isSelectImage?false:true,
                            pathImage: controller.imageFile?.path,
                            onTap: () {
                              controller.pickImage();
                              
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        CustomTextformWidget(
                          hintText: 'عنوان التبرع',
                          prefixIcon: const Icon(Icons.title, color: Colors.grey, size: 18),
                          fillColor: Colors.white,
                          maxLines: 2,
                          controller: controller.titleEditingController,
                        ),
                        CustomDropdownWidget(
                          value:  controller.selectedCategory,
                          items: _categories,
                          label: 'نوع التبرع',
                          icon: Icons.category,
                          onChanged: (value) =>  controller.selectedCategory= value!,
                        ),
                        const SizedBox(height: 12),
                        CustomDropdownWidget(
                          value:  controller.selecteStatus,
                          items: _statues,
                          label: 'حالة التبرع',
                          icon: Icons.sync_alt,
                          onChanged: (value) => controller. selecteStatus= value!
                        ),
                        const SizedBox(height: 8),
                        CustomTextformWidget(
                          hintText: 'وصف التبرع',
                          prefixIcon: const Icon(Icons.description, color: Colors.grey, size: 18),
                          fillColor: Colors.white,
                          maxLines: 3,
                          controller: controller.descriptionEditingController,
                        ),
                        CustomTextformWidget(
                          hintText: 'الكمية المطلوبة',
                          prefixIcon: const Icon(Icons.numbers, color: Colors.grey, size: 18),
                          fillColor: Colors.white,
                          controller: controller.quentityEditingController,
                        ),
                        CustomTextformWidget(
                          hintText: 'موقع استلام التبرع',
                          prefixIcon: const Icon(Icons.location_on, color: Colors.grey, size: 18),
                          fillColor: Colors.white,
                          controller: controller.receiveEditingController,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: Get.width,
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: CustomButtonWidget(
                height: 45,
                onPressed: () {
                  if(!widget.isEdit) {
                    controller.addRequestWithModel();
                  }else{
                    controller.updateRequestInFirebaseWithModel(widget.donationData!);
        
                  }
                },
                text: widget.isEdit ? 'تعديل التبرع' : 'حفظ التبرع',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
