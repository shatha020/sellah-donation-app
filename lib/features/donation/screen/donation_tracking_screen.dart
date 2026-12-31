import 'package:donate_app/core/models/donation_model.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/core/widgets/custom_button_widget.dart';
import 'package:donate_app/helpers/funcation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DonationTrackingScreen extends StatelessWidget {
  final DonationModel donationModel;
  const DonationTrackingScreen({super.key, required this.donationModel});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar:const CustomAppBarWidget(
        isCenterTitle: true,
        title: 'تتبع تبرعك',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDonationSummaryCard(),
            const SizedBox(height: 24),
            _buildTrackingTimeline(),
            const SizedBox(height: 24),
            _buildDonationDetails(),
          ],
        ),
      ),
    );
  }

  Widget _buildDonationSummaryCard() {
    final unit=donationModel.category=='مال'?'المبلغ':'العدد';
    final type=unit=='مال'? 'ريال':'قطع';
    final value=unit=='مال'? donationModel.amount:donationModel.itemCount;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10, offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              if (donationModel.itemImageUrl != null && donationModel.itemImageUrl!.isNotEmpty)
            
              Padding(
                padding: const EdgeInsets.all(12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    donationModel.itemImageUrl!,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey[200],
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image, color: Colors.grey),
                      );
                    },
                  ),
                ),
              ),
          
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      donationModel.charityName ?? 'جمعية البر الخيرية',
                      style: const TextStyle( fontSize: 18,fontWeight: FontWeight.bold ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'تبرع لصالح مشروع كفالة الأيتام',
                      style: TextStyle( color: Colors.grey[600],fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoItem(unit, '$value $type'),
              _buildInfoItem('نوع التبرع', donationModel.category??''),
              _buildInfoItem('تاريخ التبرع', DateFormat('yyyy/MM/dd').format(convertToDateTime(donationModel.deliveryDate))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildTrackingTimeline() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'حالة التبرع',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildTimelineItem(
            'تم استلام التبرع',
            '2023/10/15 10:30 ص',
            true,
            true,
          ),
          _buildTimelineItem(
            'جاري تحويل المبلغ للجمعية',
            '2023/10/15 11:45 ص',
            true,
            false,
          ),
          _buildTimelineItem(
            'تم استلام  من الجمعية',
            '2023/10/16 09:15 ص',
            false,
            false,
          ),
     
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String title, String date, bool isCompleted, bool isCurrent) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted 
                      ? const Color(0xFF2E7D32)
                      : Colors.grey[300],
                  border: isCurrent
                      ? Border.all(
                          color: const Color(0xFF2E7D32),
                          width: 2,
                        )
                      : null,
                ),
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      )
                    : null,
              ),
              if (!isCompleted)
                Container(
                  width: 2,
                  height: 40,
                  color: Colors.grey[300],
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                    color: isCurrent ? const Color(0xFF2E7D32) : Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonationDetails() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'تفاصيل التبرع',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow('رقم المرجع', '#DON-2023-1254'),
          _buildDetailRow('اسم المتبرع', donationModel.donorName??''),
          _buildDetailRow('رقم الجوال', '—'),
          const SizedBox(height: 16),
          SizedBox(
            height: 45,
            width: double.infinity,
            child: CustomButtonWidget(text: 'تحميل إيصال التبرع',  onPressed: (){

            }),
          ),
        
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}