import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_button_widget.dart';
import 'package:donate_app/utill/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/widgets/custom_textform_widget.dart';

class BigPartnersScreen extends StatefulWidget {
  const BigPartnersScreen({super.key});

  @override
  State<BigPartnersScreen> createState() => _BigPartnersScreenState();
}

class _BigPartnersScreenState extends State<BigPartnersScreen> {
  final CollectionReference _partnersRef = FirebaseFirestore.instance.collection('partner');
  final nameController = TextEditingController();
  final donationsController = TextEditingController();
  final quantityController = TextEditingController();
  final phoneController = TextEditingController();
  String selectedType = 'مطعم';

  @override
  void dispose() {
    nameController.dispose();
    donationsController.dispose();
    quantityController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        title:('شراكات مع جهات كبيرة'),
        isCenterTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(),
            const SizedBox(height: 30),
            _buildPartnersList(),
            const SizedBox(height: 30),
            _buildHowToParticipateSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showPartnerForm(context),
        icon: const Icon(Icons.handshake),
        label: const Text('كن شريكاً'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildHeaderSection() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'شركاؤنا من الجهات الكبيرة',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(
          'نقدر شراكاتنا مع المطاعم والسوبرماركات والجهات الكبيرة التي تساهم في دعم مستحقينا من خلال التبرع بالمواد الغذائية وبقايا الطعام الصالحة للاستهلاك.',
          style: TextStyle(fontSize: 16, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildHowToParticipateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'كيف تشارك معنا؟',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        _buildStep(
          icon: Icons.contact_page,
          title: 'التواصل معنا',
          description: 'اتصل بفريق الشراكات أو املأ نموذج الشراكة',
        ),
        _buildStep(
          icon: Icons.assignment,
          title: 'توقيع الاتفاقية',
          description: 'نوقع معك اتفاقية شراكة تحدد مساهماتك',
        ),
        _buildStep(
          icon: Icons.schedule,
          title: 'جدولة التبرعات',
          description: 'نحدد معاً جدولاً لاستلام التبرعات (يومي/أسبوعي/شهري)',
        ),
        _buildStep(
          icon: Icons.delivery_dining,
          title: 'النقل والتوزيع',
          description: 'نقوم باستلام التبرعات وتوزيعها على المستحقين',
        ),
      ],
    );
  }

  Widget _buildStep({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: ColorResources.primaryColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartnersList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'أبرز شركائنا',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        StreamBuilder<QuerySnapshot>(
            stream: _partnersRef.limit(4).snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Text('حدث خطأ في جلب البيانات');
            }

            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Text('لا يوجد شركاء مسجلين بعد');
            }

            return ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: snapshot.data!.docs.length,
              separatorBuilder: (context, index) => const SizedBox(height: 15),
              itemBuilder: (context, index) {
                final partner = snapshot.data!.docs[index];
                return _buildPartnerCard(
                  Partner(
                    id: partner.id,
                    name: partner['name'],
                    type: partner['type'],
                    logo: partner['logo'],
                    donations: partner['donations'],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildPartnerCard(Partner partner) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: partner.logo.isNotEmpty
                  ? Image.network(
                      partner.logo,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _buildPlaceholderIcon(),
                    )
                  : _buildPlaceholderIcon(),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    partner.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          partner.type,
                          style: TextStyle(
                            color: Colors.green[800],
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'يتبرع بـ: ${partner.donations}',
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Container(
      width: 80,
      height: 80,
      color: Colors.grey[200],
      child: const Icon(Icons.business, size: 40),
    );
  }

  void _showPartnerForm(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'نموذج الشراكة',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 20),
                CustomTextformWidget(
                  height: 45,
                  isInputBorder: false,
                  isFilled: true,
                  controller: nameController,
                  hintText: 'اسم الجهة',
                  
                ),
                const SizedBox(height: 15),
                DropdownButtonFormField<String>(
                  value: selectedType,
                  decoration: const InputDecoration(
                    labelText: 'نوع الجهة',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    'مطعم',
                    'سوبرماركت',
                    'مخبز',
                    'مقهى',
                    'فندق',
                    'شركة',
                    'أخرى'
                  ].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedType = value!;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يجب اختيار نوع الجهة';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                CustomTextformWidget(
                  height: 45,
                  isInputBorder: false,
                  isFilled: true,
                  controller: donationsController,
                  hintText: 'نوع التبرع المتوقع',
           
               
                ),
                const SizedBox(height: 15),
                CustomTextformWidget(
                  height: 45,
                  isInputBorder: false,
                  isFilled: true,
                  controller: quantityController,
                  hintText: 'كمية التبرع المتوقعة',
                  keyboardType: TextInputType.number,
             
                ),
                const SizedBox(height: 15),
                CustomTextformWidget(
                  height: 45,
                  isInputBorder: false,
                  isFilled: true,
                  controller: phoneController,
                  hintText: 'رقم التواصل',
                  keyboardType: TextInputType.phone,
                 
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: CustomButtonWidget(
                    height: 45,
                    text:'رسال طلب' ,
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        try {
                          await _partnersRef.add({
                            'name': nameController.text,
                            'type': selectedType,
                            'donations': donationsController.text,
                            'quantity': quantityController.text,
                            'phone': phoneController.text,
                            'logo': '',
                            'createdAt': FieldValue.serverTimestamp(),
                          });

                          // مسح الحقول بعد الإضافة
                          nameController.clear();
                          donationsController.clear();
                          quantityController.clear();
                          phoneController.clear();

                          Get.back();
                      
                          
                        } catch (e) {
                          Get.snackbar(
                            'خطأ',
                            'حدث خطأ أثناء الإرسال: $e',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                            Get.snackbar(
                            'تم الإرسال',
                            'سيتم التواصل معك خلال 48 ساعة',
                            snackPosition: SnackPosition.TOP,
                            backgroundColor: Theme.of(context).primaryColor,
                   
                            colorText: Colors.white,
                          );
                      }
                    },
                 
          
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Partner {
  final String id;
  final String name;
  final String type;
  final String logo;
  final String donations;

  Partner({
    required this.id,
    required this.name,
    required this.type,
    required this.logo,
    required this.donations,
  });
}