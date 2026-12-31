import 'package:donate_app/core/widgets/custom_button_widget.dart';
import 'package:donate_app/core/widgets/custom_textform_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BigPartnersScreen extends StatelessWidget {
  const BigPartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شراكات مع جهات كبيرة'),
        centerTitle: true,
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
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _buildHeaderSection() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'أمثلة على الشراكات المحتملة',
        ),
        SizedBox(height: 10),
        Text(
          'تصوّر تجريبي لشراكات محتملة مع المطاعم والسوبرماركات والجهات الكبيرة لدعم التبرعات الغذائية.',
          style: TextStyle(fontSize: 16, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildPartnersList() {
    final List<Partner> partners = [
      Partner(
        name: 'مطعم تجريبي',
        type: 'مطاعم',
        donations: 'بقايا طعام يومية',
      ),
      Partner(
        name: 'سوبرماركت تجريبي',
        type: 'سوبرماركت',
        donations: 'مواد غذائية قريبة من الانتهاء',
      ),
      Partner(
        name: 'مخبز تجريبي',
        type: 'مخابز',
        donations: 'فائض الخبز اليومي',
      ),
      Partner(
        name: 'مقهى تجريبي',
        type: 'مقاهي',
        donations: 'معجنات وفواكه',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'نماذج توضيحية للشركاء',
        ),
        const SizedBox(height: 15),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: partners.length,
          separatorBuilder: (context, index) => const SizedBox(height: 15),
          itemBuilder: (context, index) => _buildPartnerCard(partners[index]),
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
              child: Container(
                width: 80,
                height: 80,
                color: Colors.grey[200],
                child: const Icon(Icons.storefront, size: 40),
              ),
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

  Widget _buildHowToParticipateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'كيف تشارك معنا؟',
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
              color: Colors.green[100],
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.green[800]),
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

  void _showPartnerForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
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
              const CustomTextformWidget(
                height: 45,
                isInputBorder: false,
                isFilled: true,
                // controller: ,
                hintText: 'اسم الجهة',
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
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
                onChanged: (value) {},
              ),
              const SizedBox(height: 15),
              const CustomTextformWidget(
                hintText: 'نوع التبرع المتوقع',
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'كمية التبرع المتوقعة',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'رقم التواصل',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: CustomButtonWidget(
                    text: 'رسال طلب',
                    onPressed: () {
                      Get.back();
                      Get.snackbar(
                        'تم الإرسال',
                        'سيتم التواصل معك خلال 48 ساعة',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                      );
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Partner {
  final String name;
  final String type;

  final String donations;

  Partner({
    required this.name,
    required this.type,

    required this.donations,
  });
}
