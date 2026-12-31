import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(title: 'services'.tr),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: List.generate(3, (index) => _buildServiceContainer(index)),
        ),
      ),
    );
  }

  Widget _buildServiceContainer(int index) {
    final List<List<Map<String, dynamic>>> categories = [
      [
        {'icon': Icons.campaign, 'label': 'campaigns'},
        {'icon': Icons.school, 'label': 'school_supplies'},
        {'icon': Icons.eco, 'label': 'environmental'},
      ],
      [
        {'icon': Icons.volunteer_activism, 'label': 'volunteering'},
        {'icon': Icons.handshake, 'label': 'شراكة'},
        {'icon': Icons.category, 'label': 'others'},
      ],
      [
        {'icon': Icons.category, 'label': 'others'},
        {'icon': Icons.category, 'label': 'others'},
        {'icon': Icons.category, 'label': 'others'},
      ],
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 20,
          // runSpacing: 12,
          children: categories[index]
              .map((item) =>
                  _CategoryItem(icon: item['icon'], label: item['label']))
              .toList(),
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _CategoryItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 70,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border:
                Border.all(color: Theme.of(context).primaryColor, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 28,
            color: Theme.of(context).primaryColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label.tr,
          style: const TextStyle(
            // color: Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
