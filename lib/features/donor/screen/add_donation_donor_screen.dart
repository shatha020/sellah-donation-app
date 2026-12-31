import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_button_widget.dart';
import 'package:donate_app/f.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/models/donation_model.dart';
import '../../../core/storage/app_storage.dart';
import '../../../utill/color_resources.dart';
import '../controller/donar_controller.dart';

class AddDonationDonorScreen extends StatefulWidget {
  const AddDonationDonorScreen({super.key});

  @override
  State<AddDonationDonorScreen> createState() => _DonationPageState();
}

class DonationType {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  DonationType({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

class _DonationPageState extends State<AddDonationDonorScreen> {
  final List<DonationType> _donationTypes = [
    DonationType(
      id: 'material',
      name: 'تبرع عيني',
      icon: Icons.shopping_basket,
      color: ColorResources.primaryColor,
    ),
    DonationType(
      id: 'financial',
      name: 'تبرع مالي',
      icon: Icons.attach_money,
      color: ColorResources.secondaryColor,
    ),
    DonationType(
      id: 'volunteer',
      name: 'التطوع بالوقت',
      icon: Icons.access_time,
      color: ColorResources.secondaryColor,
    ),
  ];

  final List<String> _selectedDays = [];
  String? _selectedDonationType;
  String? _selectedCategory;
  String? _selecteCharity;
  
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  String? _selectedCondition;
  Timestamp? _selectedDate;
  String? _selectedDeliveryMethod;
  final TextEditingController _notesController = TextEditingController();

  final List<String> _materialCategories = [
    'ملابس',
    'طعام',
    'أثاث',
    'أجهزة',
    'أدوات مدرسية',
    'أدوية',
    'أخرى'
  ];

  final List<String> _conditions = [
    'جديد',
    'مستعمل - ممتاز',
    'مستعمل - جيد',
  ];

  final List<String> _deliveryMethods = [
    'تسليم مباشر للمركز',
    'استلام بواسطة مندوب',
  ];

  final DonarController controller = Get.put(DonarController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarWidget(
        isCenterTitle: true,
        title: 'تبرع',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStepHeader(1, 'اختر نوع التبرع'),
            const SizedBox(height: 15),
            _buildDonationTypeCards(),
            const SizedBox(height: 30),
            
            if (_selectedDonationType != null) ...[
              _buildStepHeader(2, 'املأ معلومات التبرع'),
              const SizedBox(height: 15),
              
              if (_selectedDonationType == 'material')
                GetBuilder<DonarController>(
                  builder: (controller) => controller.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _buildMaterialDonationForm(),
                ),
              
              if (_selectedDonationType == 'financial')
                _buildFinancialDonationForm(),
              
              if (_selectedDonationType == 'volunteer')
                _buildVolunteerDonationForm(),
              
              const SizedBox(height: 20),
              SizedBox(
                width: Get.width,
                child: CustomButtonWidget(
                  text: 'تبرع الان',
                  onPressed: _submitDonation,
                  height: 45,
                ),
              )
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVolunteerDonationForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFormField(
          label: 'نوع التطوع',
          child: DropdownButtonFormField<String>(
            decoration: _inputDecoration(hintText: 'اختر نوع التطوع'),
            items: [
              ' تعليم وتدريس الاطفال',
              'دعم المحتاجين',
              'رعاية مسنين',
              'مساعدة أيتام',
              'تنظيم فعاليات',
              'توزيع وجبات',
              'أخرى'
            ].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedCategory = value;
              });
            },
          ),
        ),

        _buildFormField(
          label: 'حدد الجمعية',
          child: DropdownButtonFormField<String>(
            value: _selecteCharity,
            decoration: _inputDecoration(hintText: 'اختر الجمعية'),
            items: controller.charityList.map((charity) {
              return DropdownMenuItem<String>(
                value: charity['id'],
                child: Text(charity['name'] ?? ''),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selecteCharity = value;
              });
            },
          ),
        ),

        _buildFormField(
          label: 'المهارات التي تمتلكها',
          child: TextFormField(
            controller: _descriptionController,
            decoration: _inputDecoration(hintText: 'اذكر مهاراتك المتعلقة بالتطوع...'),
            maxLines: 3,
          ),
        ),

        _buildFormField(
          label: 'عدد الساعات المتاحة أسبوعياً',
          child: TextFormField(
            controller: _quantityController,
            decoration: _inputDecoration(hintText: 'عدد الساعات'),
            keyboardType: TextInputType.number,
          ),
        ),

        _buildFormField(
          label: 'الأيام المتاحة',
          child: Wrap(
            spacing: 8,
            children: [
              'السبت', 'الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'
            ].map((day) {
              return FilterChip(
                label: Text(day),
                selected: _selectedDays.contains(day),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedDays.add(day);
                    } else {
                      _selectedDays.remove(day);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ),

        _buildFormField(
          label: 'ملاحظات إضافية',
          child: TextFormField(
            controller: _notesController,
            decoration: _inputDecoration(hintText: 'أي معلومات إضافية...'),
            maxLines: 3,
          ),
        ),
      ],
    );
  }

  Future<void> _submitDonation() async {
    try {
      DonationModel newDonation = DonationModel(
        charityId: _selecteCharity,
        userId: AppStorage.getUserId(),
        notes: _notesController.text.trim(),
        createdAt: Timestamp.fromDate(DateTime.now()),
        donationDate: Timestamp.fromDate(DateTime.now()),
        category: _selectedDonationType,
      );

      if (_selectedDonationType == 'material') {
        newDonation.itemCount = int.tryParse(_quantityController.text.trim());
        newDonation.category = _selectedCategory;
        newDonation.deliveryDate = _selectedDate;
        newDonation.deliveryMethod = _selectedDeliveryMethod;
        newDonation.status = _selectedCondition;
      } 
      else if (_selectedDonationType == 'financial') {
        newDonation.amount = double.tryParse(_quantityController.text.trim());
      } 
      else if (_selectedDonationType == 'volunteer') {
        // newDonation.volunteerType = _selectedCategory;
        // newDonation.availableDays = _selectedDays;
        // newDonation.weeklyHours = int.tryParse(_quantityController.text.trim());
        // newDonation.skills = _descriptionController.text.trim();
      }

      await FirebaseFirestore.instance
        .collection('donations')
        .add(newDonation.toMap());
     
      Get.snackbar(
        'تم بنجاح',
        'سيتم التواصل معك قريباً',
        snackPosition: SnackPosition.BOTTOM,
      );
      _showSuccessDialog();
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء إرسال التبرع',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Widget _buildStepHeader(int stepNumber, String title) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$stepNumber',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildDonationTypeCards() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 0.6,
      mainAxisSpacing: 1,
      crossAxisSpacing: 1,
      padding: const EdgeInsets.all(4),
      children: _donationTypes.map((type) {
        final isSelected = _selectedDonationType == type.id;

        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isSelected ? type.color : Colors.grey[200]!,
              width: 1,
            ),
          ),
          color: isSelected ? type.color.withOpacity(0.01) : Colors.white,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              setState(() {
                _selectedDonationType = type.id;
                _selectedCategory = null;
                _selectedDays.clear();
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? type.color.withOpacity(0.1)
                          : Colors.grey[50],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      type.icon,
                      size: 28,
                      color: isSelected ? type.color : Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    type.name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? type.color : Colors.grey[800],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (isSelected) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: 24,
                      height: 2,
                      decoration: BoxDecoration(
                        color: type.color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMaterialDonationForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFormField(
          label: 'نوع التبرع العيني',
          child: DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: _inputDecoration(hintText: 'اختر النوع'),
            items: _materialCategories.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedCategory = value;
              });
            },
          ),
        ),
        _buildFormField(
          label: 'حدد الجمعية المراد تبرع لها',
          child: DropdownButtonFormField<String>(
            value:_selecteCharity,
            decoration: _inputDecoration(hintText: 'اختر الجمعية'),
            items: controller.charityList.map((charity) {
              return DropdownMenuItem<String>(
                value: charity['id'],
                child: Text(charity['name'] ?? ''),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selecteCharity = value;
              });
            },
          ),
        ),
        _buildFormField(
          label: 'وصف التبرع',
          child: _buildTextFormWidget(
            controller: _descriptionController,
            decoration: _inputDecoration(hintText: 'وصف التبرع...'),
            max: 2,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                label: 'الكمية',
                child: _buildTextFormWidget(
                  controller: _quantityController,
                  decoration: _inputDecoration(hintText: 'العدد'),
                  keyboardType: TextInputType.number,
                  max: 1,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildFormField(
                label: 'الحالة',
                child: DropdownButtonFormField<String>(
                  value: _selectedCondition,
                  decoration: _inputDecoration(hintText: 'اختر الحالة'),
                  items: _conditions.map((condition) {
                    return DropdownMenuItem(
                      value: condition,
                      child: Text(condition),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCondition = value;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
        _buildFormField(
          label: 'تاريخ التبرع',
          child: InkWell(
            onTap: () => _selectDate(context),
            child: InputDecorator(
              decoration: _inputDecoration(hintText: 'اختر التاريخ'),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _selectedDate != null ? 'yyyy/MM/dd' : 'اختر التاريخ',
                    style: TextStyle(
                      color: _selectedDate != null
                          ? Colors.black
                          : Colors.grey[600],
                    ),
                  ),
                  const Icon(Icons.calendar_today, size: 20),
                ],
              ),
            ),
          ),
        ),
        _buildFormField(
          label: 'طريقة التسليم',
          child: DropdownButtonFormField<String>(
            value: _selectedDeliveryMethod,
            decoration: _inputDecoration(hintText: 'اختر الطريقة'),
            items: _deliveryMethods.map((method) {
              return DropdownMenuItem(
                value: method,
                child: Text(method),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedDeliveryMethod = value;
              });
            },
          ),
        ),
        _buildFormField(
          bottom: 0,
          label: 'ملاحظات إضافية (اختياري)',
          child: TextFormField(
            controller: _notesController,
            decoration: _inputDecoration(hintText: 'أي تفاصيل إضافية...'),
            maxLines: 3,
          ),
        ),
        TextButton.icon(
          onPressed: (){},
          icon: const Icon(Icons.my_location_outlined, color: Colors.grey),
          label: const Text('استخدم الموقع الحالي',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
        _buildFormField(
          label: 'المرفقات',
          bottom: 0,
          child: Container(
            width: Get.width,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Icon(Icons.image_outlined),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildFinancialDonationForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFormField(
          label: 'المبلغ (ريال سعودي)',
          child: TextFormField(
            controller: _quantityController,
            decoration: _inputDecoration(
              hintText: 'أدخل المبلغ',
              prefixIcon: const Icon(Icons.attach_money, color: Colors.green),
            ),
            keyboardType: TextInputType.number,
          ),
        ),
        _buildFormField(
          label: 'تاريخ التبرع',
          child: InkWell(
            onTap: () => _selectDate(context),
            child: InputDecorator(
              decoration: _inputDecoration(hintText: 'اختر التاريخ'),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _selectedDate != null ? 'yyyy/MM/dd' : 'اختر التاريخ',
                    style: TextStyle(
                      color: _selectedDate != null
                          ? Colors.black
                          : Colors.grey[600],
                    ),
                  ),
                  const Icon(Icons.calendar_today, size: 20),
                ],
              ),
            ),
          ),
        ),
        _buildFormField(
          label: 'ملاحظات إضافية (اختياري)',
          child: TextFormField(
            controller: _notesController,
            decoration: _inputDecoration(hintText: 'أي تفاصيل إضافية...'),
            maxLines: 3,
          ),
        ),
      ],
    );
  }

  TextFormField _buildTextFormWidget({
    final TextEditingController? controller,
    final int? max,
    final InputDecoration? decoration,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      onFieldSubmitted: (value) => FocusScope.of(context).unfocus(),
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
      controller: controller,
      decoration: decoration,
      maxLines: max ?? 2,
      keyboardType: keyboardType,
    );
  }

  Widget _buildFormField({
    required String label,
    required Widget child,
    final double? bottom,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottom ?? 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          child,
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    String? hintText,
    Widget? prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey[600]),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color.fromARGB(255, 238, 235, 235)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      filled: true,
      fillColor: Colors.white,
      prefixIcon: prefixIcon,
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = Timestamp.fromDate(picked);
      });
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد التبرع'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/image/Picsart_25-04-15_22-16-01-030.jpg', height: 100),
            const SizedBox(height: 20),
            const Text(
              'شكراً لتبرعك الكريم!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'سيتم التواصل معك خلال 24 ساعة لتحديد تفاصيل التسليم',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('تم'),
          ),
        ],
      ),
    );
  }
}