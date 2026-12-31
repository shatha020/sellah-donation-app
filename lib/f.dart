import 'package:flutter/material.dart';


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

class DonationItem {
  final String id;
  final String type;
  final String category;
  final String description;
  final int quantity;
  final String condition;
  final DateTime donationDate;
  final String deliveryMethod;
  final String? notes;

  DonationItem({
    required this.id,
    required this.type,
    required this.category,
    required this.description,
    required this.quantity,
    required this.condition,
    required this.donationDate,
    required this.deliveryMethod,
    this.notes,
  });
}

class DonationPage extends StatefulWidget {
  const DonationPage({super.key});

  @override
  State<DonationPage> createState() => _DonationPageState();
}

class _DonationPageState extends State<DonationPage> {
  final List<DonationType> _donationTypes = [
    DonationType(
      id: 'material',
      name: 'تبرع عيني',
      icon: Icons.shopping_basket,
      color: Colors.orange,
    ),
    DonationType(
      id: 'financial',
      name: 'تبرع مالي',
      icon: Icons.attach_money,
      color: Colors.green,
    ),
  ];

  final List<DonationItem> _donationCart = [];
  String? _selectedDonationType;
  String? _selectedCategory;
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  String? _selectedCondition;
  DateTime? _selectedDate;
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
    'مستعمل - مقبول'
  ];

  final List<String> _deliveryMethods = [
    'تسليم مباشر للمركز',
    'استلام بواسطة مندوب',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التبرع الخيري',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          if (_donationCart.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                icon: Stack(
                  children: [
                    const Icon(Icons.shopping_cart_outlined, size: 28),
                    Positioned(
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '${_donationCart.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
                onPressed: _showDonationCart,
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Step 1: Choose Donation Type
            _buildStepHeader(1, 'اختر نوع التبرع'),
            const SizedBox(height: 15),
            _buildDonationTypeCards(),
            const SizedBox(height: 30),
            
            // Step 2: Donation Form
            if (_selectedDonationType != null) ...[
              _buildStepHeader(2, 'املأ معلومات التبرع'),
              const SizedBox(height: 15),
              if (_selectedDonationType == 'material') _buildMaterialDonationForm(),
              if (_selectedDonationType == 'financial') _buildFinancialDonationForm(),
              const SizedBox(height: 20),
              _buildAddToCartButton(),
            ],
          ],
        ),
      ),
    );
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
      crossAxisCount: 2,
      childAspectRatio: 1.2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      children: _donationTypes.map((type) {
        return InkWell(
          onTap: () {
            setState(() {
              _selectedDonationType = type.id;
              _selectedCategory = null;
            });
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: _selectedDonationType == type.id
                  ? type.color.withOpacity(0.2)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _selectedDonationType == type.id
                    ? type.color
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(type.icon, size: 40, color: type.color),
                const SizedBox(height: 10),
                Text(
                  type.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: type.color,
                  ),
                ),
              ],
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
        // Donation Category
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
        
        // Description
        _buildFormField(
          label: 'وصف التبرع',
          child: TextFormField(
            controller: _descriptionController,
            decoration: _inputDecoration(hintText: 'وصف التبرع...'),
            maxLines: 2,
          ),
        ),
        
        // Quantity and Condition
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                label: 'الكمية',
                child: TextFormField(
                  controller: _quantityController,
                  decoration: _inputDecoration(hintText: 'العدد'),
                  keyboardType: TextInputType.number,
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
        
        // Donation Date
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
                    _selectedDate != null
                        ? ('yyyy/MM/dd')
                        : 'اختر التاريخ',
                    style: TextStyle(
                      color: _selectedDate != null ? Colors.black : Colors.grey[600],
                    ),
                  ),
                  const Icon(Icons.calendar_today, size: 20),
                ],
              ),
            ),
          ),
        ),
        
        // Delivery Method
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
        
        // Additional Notes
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

  Widget _buildFinancialDonationForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Amount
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
        
        // Donation Date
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
                    _selectedDate != null
                        ? ('yyyy/MM/dd')
                        : 'اختر التاريخ',
                    style: TextStyle(
                      color: _selectedDate != null ? Colors.black : Colors.grey[600],
                    ),
                  ),
                  const Icon(Icons.calendar_today, size: 20),
                ],
              ),
            ),
          ),
        ),
        
        // Additional Notes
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

  Widget _buildAddToCartButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _addToCart,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          'إضافة إلى سلة التبرعات',
          style: TextStyle(fontSize: 16),
        ),
      ),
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
        _selectedDate = picked;
      });
    }
  }

  void _addToCart() {
    if (_validateForm()) {
      final newDonation = DonationItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: _selectedDonationType!,
        category: _selectedCategory ?? 'مالي',
        description: _descriptionController.text,
        quantity: int.tryParse(_quantityController.text) ?? 1,
        condition: _selectedCondition ?? 'جديد',
        donationDate: _selectedDate ?? DateTime.now(),
        deliveryMethod: _selectedDeliveryMethod ?? _deliveryMethods.first,
        notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      );

      setState(() {
        _donationCart.add(newDonation);
        _resetForm();
      });

      // Show success animation
      _showSuccessAnimation();
    }
  }

  void _showSuccessAnimation() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(
                Icons.check,
                color: Colors.green,
                size: 50,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'تمت الإضافة بنجاح',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      // Navigator.of(context).pop();
    });
  }

  bool _validateForm() {
    if (_selectedDonationType == null) {
      _showErrorSnackBar('الرجاء اختيار نوع التبرع');
      return false;
    }

    if (_selectedDonationType == 'material' && _selectedCategory == null) {
      _showErrorSnackBar('الرجاء اختيار نوع التبرع العيني');
      return false;
    }

    if (_quantityController.text.isEmpty) {
      _showErrorSnackBar(
        _selectedDonationType == 'financial' 
            ? 'الرجاء إدخال المبلغ' 
            : 'الرجاء إدخال الكمية',
      );
      return false;
    }

    if (_selectedDonationType == 'material' && _selectedCondition == null) {
      _showErrorSnackBar('الرجاء اختيار حالة التبرع');
      return false;
    }

    if (_selectedDeliveryMethod == null && _selectedDonationType == 'material') {
      _showErrorSnackBar('الرجاء اختيار طريقة التسليم');
      return false;
    }

    return true;
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(10),
      ),
    );
  }

  void _resetForm() {
    _descriptionController.clear();
    _quantityController.clear();
    _notesController.clear();
    setState(() {
      _selectedCategory = null;
      _selectedCondition = null;
      _selectedDeliveryMethod = null;
      _selectedDate = null;
    });
  }

  void _showDonationCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height * 0.85,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'سلة التبرعات',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(),
            
            if (_donationCart.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 60,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'سلة التبرعات فارغة',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              Expanded(
                child: ListView.separated(
                  itemCount: _donationCart.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final donation = _donationCart[index];
                    return _buildDonationCartItem(donation, index);
                  },
                ),
              ),
              
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'عدد التبرعات: ${_donationCart.length}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _submitDonations,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('تأكيد التبرعات'),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDonationCartItem(DonationItem donation, int index) {
    return Dismissible(
      key: Key(donation.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        setState(() {
          _donationCart.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم حذف التبرع من السلة'),
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: donation.type == 'financial' 
                ? Colors.green[100] 
                : Colors.orange[100],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            donation.type == 'financial' 
                ? Icons.attach_money 
                : Icons.shopping_basket,
            color: donation.type == 'financial' ? Colors.green : Colors.orange,
          ),
        ),
        title: Text(
          donation.type == 'financial'
              ? 'تبرع مالي: ${donation.quantity} ر.س'
              : donation.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (donation.type == 'material') ...[
              Text('الكمية: ${donation.quantity}'),
              Text('الحالة: ${donation.condition}'),
            ],
            const Text('التاريخ: ${('yyyy/MM/dd')}'),
            if (donation.notes != null && donation.notes!.isNotEmpty)
              Text(
                'ملاحظات: ${donation.notes}',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
      ),
    );
  }

  void _submitDonations() {
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد التبرع'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_outline, size: 100),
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
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Close cart
              setState(() {
                _donationCart.clear();
              });
            },
            child: const Text('تم'),
          ),
        ],
      ),
    );
  }
}

