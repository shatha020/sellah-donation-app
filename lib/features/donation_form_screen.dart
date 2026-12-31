import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/app.dart';
import 'package:donate_app/core/models/location_user_model.dart';
import 'package:donate_app/core/storage/app_storage.dart';
import 'package:donate_app/features/home/screen/home_screen.dart';
import 'package:donate_app/utill/color_resources.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_button_widget.dart';
import 'package:donate_app/core/widgets/custom_textform_widget.dart';

import '../core/models/donation_model.dart';
import '../core/models/request_model.dart';

class DonationFormScreen extends StatefulWidget {
   final RequestDonationModel donationModel;

  const DonationFormScreen({
    super.key, 
    required this.donationModel
  });

  @override
  State<DonationFormScreen> createState() => _DonationFormScreenState();
}

class _DonationFormScreenState extends State<DonationFormScreen> {
  bool _acceptPolicy = false;
  String? _selectedPeriod = 'morning';
  final Color _primaryColor = const Color(0xFF01766F);
  final Color _darkBlue = ColorResources.primaryColor;
  
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _conditionController = TextEditingController();
  final TextEditingController _deliveryDateController = TextEditingController();
   final TextEditingController _notesController = TextEditingController();
   
  
  
  Timestamp? _selectedDate;
  bool _hasSavedData = false;
    String? _selectedDeliveryMethod;
   final List<String> _deliveryMethods = [
    'تسليم مباشر للمركز',
    'استلام بواسطة مندوب',
  ];

  @override
  void initState() {
    super.initState();
    _checkSavedData();
  }

 void _checkSavedData()  {
    final hasData = AppStorage.hasSavedData();
    setState(() => _hasSavedData = hasData);
  }

  Future<void> _loadSavedData(LocationUserModel location) async {
    setState(() {
      _cityController.text = location.city ?? '';
      _streetController.text = location.street ?? '';
      _unitController.text = location.unit ?? '';
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: _primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    // ignore: unrelated_type_equality_checks
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate =  Timestamp.fromDate(picked) );
    }
  }


  @override
  Widget build(BuildContext context) {
     RequestDonationModel donationModel = widget.donationModel;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: const CustomAppBarWidget(
        title: 'تقديم تبرع عيني',
        isCenterTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_hasSavedData) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        icon: const Icon(Icons.history, size: 18),
                        label: const Text('تعبئة البيانات المحفوظة'),
                        onPressed: () => _loadSavedData(AppStorage.getCurrentLocation()!),
                        style: TextButton.styleFrom(
                          foregroundColor: _primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSectionHeader('عنوان استلام التبرع'),
                      TextButton.icon(
                        icon: const Icon(Icons.my_location, size: 18),
                        label: const Text('موقعي الحالي'),
                        onPressed:(){
                          AppStorage.getCurrentLocation();
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: _primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  Container(
                    decoration: BoxDecoration(
                      color: _darkBlue,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        _buildAddressField('المدينة/الحي *', _cityController),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: _buildAddressField('الشارع *', _streetController)),
                            const SizedBox(width: 8),
                            Expanded(child: _buildAddressField('رقم المبنى *', _buildingController)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: _buildAddressField('الاسم *', _nameController)),
                            const SizedBox(width: 8),
                            Expanded(child: _buildAddressField('رقم الجوال *', _phoneController)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionHeader('معلومات التبرع'),
                  const SizedBox(height: 8),
                  _buildLabeledField('الكمية المراد التبرع بها', controller: _quantityController),
                  const SizedBox(height: 12),
                  _buildLabeledField('حالة المواد', controller: _conditionController),
                  const SizedBox(height: 16),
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
                    label: 'ملاحظات إضافية (اختياري)',
                    child: TextFormField(
                      controller: _notesController,
                      decoration: _inputDecoration(hintText: 'أي تفاصيل إضافية...'),
                      maxLines: 3,
                    ),
        ),
                  _buildSectionHeader('موعد استلام التبرع'),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => _selectDate(context),
                    child: AbsorbPointer(
                      child: _buildLabeledField(
                        controller:_deliveryDateController ,
                        'تاريخ التسليم *',
                        hint: _selectedDate != null 
                            ? DateFormat('yyyy/MM/dd').format(_selectedDate!.toDate())
                            : 'اختر التاريخ',
                        suffixIcon: Icons.calendar_today,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  Text(
                    'الفترة المناسبة *',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 6),
                  _buildPeriodRadio('الفترة الصباحية: 8 ص - 12 م', 'morning'),
                  _buildPeriodRadio('الفترة المسائية: 12 م - 4 م', 'afternoon'),
                  const SizedBox(height: 16),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: _acceptPolicy,
                          onChanged: (val) => setState(() => _acceptPolicy = val!),
                          activeColor: _primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                              height: 1.4,
                            ),
                            children: [
                              const TextSpan(text: 'أوافق على '),
                              TextSpan(
                                text: 'شروط الخصوصية',
                                style: TextStyle(
                                  color: _primaryColor,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              const TextSpan(text: ' وسياسة استخدام البيانات'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'يرجى التأكد من صحة المعلومات المدخلة',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            width: Get.width,
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: CustomButtonWidget(
              text: 'ارسال التبرع',
              height: 45,
              onPressed: () async {
                
                 final location= LocationUserModel(
                    city: _cityController.text.trim(),
                    street: _streetController.text.trim(),
                    unit: _unitController.text.trim(),
                  );
                await AppStorage.setLocationDataUserData(
                   location
                );
// 1. إنشاء التبرع وإضافته إلى Firestore
                        DonationModel newDonation = DonationModel(
                          charityId: donationModel.charityId,
                          requestId: donationModel.requestId,
                          userId: AppStorage.getUserId(),
                          itemCount: int.tryParse(_quantityController.text.trim()),
                          category: donationModel.category,
                          deliveryDate: _selectedDate,
                          deliveryMethod: _selectedDeliveryMethod,
                          deliveryLocation: location,
                          notes: _notesController.text.trim(),
                          createdAt: Timestamp.fromDate(DateTime.now()),
                          donationDate: Timestamp.fromDate(DateTime.now()),
                          itemImageUrl: donationModel.pathImage,
                        );

                        await FirebaseFirestore.instance
                            .collection('donations')
                            .add(newDonation.toMap());

                        // Push delivery must be implemented in a trusted backend after donation creation.

                Get.snackbar(
                  'تم بنجاح',
                  'سيتم التواصل معك قريباً',
                  snackPosition: SnackPosition.BOTTOM,
                );
                Get.offAll(()=>const MainScreen());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: _darkBlue,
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
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey[300]!),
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

  Widget _buildAddressField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        CustomTextformWidget(
          controller: controller,
          hintText: label,
          fillColor: Colors.white,
        ),
      ],
    );
  }
    Widget _buildFormField({
    required String label,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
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

  Widget _buildLabeledField(String label, {
    TextEditingController? controller,
    String? hint,
    IconData? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        CustomTextformWidget(
          controller: controller,
          fillColor: Colors.white,
          isInputBorder: true,
          hintText: hint ?? label,
          suffixIcon: suffixIcon != null ? Icon(suffixIcon, size: 20) : null,
        ),
      ],
    );
  }

  Widget _buildPeriodRadio(String title, String value) {
    return RadioListTile<String>(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          color: Colors.grey[700],
        ),
      ),
      value: value,
      groupValue: _selectedPeriod,
      onChanged: (val) => setState(() => _selectedPeriod = val),
      contentPadding: EdgeInsets.zero,
      dense: true,
      activeColor: _primaryColor,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
    );
  }
}