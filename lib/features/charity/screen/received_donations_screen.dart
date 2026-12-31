import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/models/donation_model.dart';
import '../../../core/widgets/custom_appbar_widget.dart';
import '../../../core/widgets/custom_textform_widget.dart';
import '../../../services/donation_service.dart';

enum DonationStatus {
  pending('قيد الانتظار', Icons.access_time,Color.fromRGBO(230, 202, 179, 1)), // Beige (Soft pending)
  approved('مقبولة', Icons.check_circle, Color.fromRGBO(99, 60, 167, 1)), // Primary Purple
  rejected('مرفوضة', Icons.cancel, Color.fromRGBO(179, 70, 70, 1)), // Dark Red tone for contrast
  received('مستلمة', Icons.inventory, Color.fromRGBO(142, 120, 198, 1)), // Lighter Purple tone
  delivered('تم تسليمها', Icons.local_shipping, Color.fromRGBO(56, 142, 60, 1)), // لون أخضر داكن),
  completed('مكتملة', Icons.done_all, Color.fromRGBO(79, 51, 138, 1)); // Darker shade of primary

  final String arabicName;
  final IconData icon;
  final Color color;
  const DonationStatus(this.arabicName, this.icon, this.color);
}

class IncomingDonationsScreen extends StatefulWidget {
  const IncomingDonationsScreen({super.key});

  @override
  State<IncomingDonationsScreen> createState() =>
      _IncomingDonationsScreenState();
}

class _IncomingDonationsScreenState extends State<IncomingDonationsScreen> {
  String _searchQuery = '';
  DonationStatus? _selectedStatus;
  List<DonationModel> _donations = [];

  @override
  void initState() {
    super.initState();
    _loadMockDonations();
  }

 
    Future<void> _loadMockDonations() async {
      _donations = await DonationService.fetchDonations(filterByCharity: true);
      setState(() {
        
      });
    
    // _donations = [
    //   DonationModel(
    //     id: '1',
    //     donorName: 'أحمد محمد',
    //     category: 'ملابس',
    //     itemCount: 10,
    //     status: DonationStatus.approved.arabicName,
    //     // donationDate: Timestamp.fromDate(DateTime.now()),
    //     itemImageUrl:
    //         'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=500',
    //     notes: 'مقاسات مختلفة للكبار والأطفال',
    //     itemName: 'ملابس شتوية جديدة',
    //   ),
    // ];
  }

  @override
  Widget build(BuildContext context) {
    final filteredDonations = _donations.where(_filterDonation).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Light beige background
      appBar: const CustomAppBarWidget(
        title: 'التبرعات الواردة',
        // isShowAction: true,
        isCenterTitle: true,
         
       
      ),
      body: Column(
        children: [
          buildSearchFilterBar(context),
          _buildStatusFilter(),
          Expanded(
            child: filteredDonations.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemCount: filteredDonations.length,
                    itemBuilder: (context, index) {
                      return _buildDonationItem(filteredDonations[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget buildSearchFilterBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: CustomTextformWidget(
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search_outlined,
                  color: Color.fromRGBO(99, 60, 167, 1)),
              hintText: 'ابحث عن تبرع...',
              isMagin: false,
              height: 40,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusFilter() {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildStatusButton(null, 'الكل'),
          const SizedBox(width: 8),
          ...DonationStatus.values.map((status) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _buildStatusButton(status, status.arabicName),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStatusButton(DonationStatus? status, String label) {
    final isSelected = _selectedStatus == status;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) =>
          setState(() => _selectedStatus = isSelected ? null : status),
      selectedColor: status?.color.withOpacity(0.2) ?? Colors.grey[200],
      labelStyle: TextStyle(
        color: isSelected ? status?.color ?? Colors.black : Colors.grey[700],
        fontWeight: FontWeight.w500,
      ),
      avatar: status != null
          ? Icon(status.icon, size: 18, color: status.color)
          : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isSelected ? status?.color ?? Colors.grey : Colors.grey[300]!,
          width: 1,
        ),
      ),
    );
  }

  bool _filterDonation(DonationModel donation) {
    final matchesSearch =
        donation.donorName!.toLowerCase().contains(_searchQuery) ||
            donation.category!.toLowerCase().contains(_searchQuery) ||
            donation.donorName!.toLowerCase().contains(_searchQuery);

    final matchesStatus = _selectedStatus == null ||
        donation.status == _selectedStatus?.arabicName;

    return matchesSearch && matchesStatus;
  }

  Widget _buildDonationItem(DonationModel donation) {
    final status = DonationStatus.values.firstWhere(
      (s) => s.arabicName == donation.status,
      orElse: () => DonationStatus.pending,
    );

    return Card(
      elevation: 4,
      shadowColor: Colors.grey.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _showDonationDetails(donation),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color.fromRGBO(230, 202, 179, 1),
                    backgroundImage: NetworkImage(
                      'https://randomuser.me/api/portraits/lego/5.jpg',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          donation.donorName ?? 'a',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Color.fromRGBO(99, 60, 167, 1),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          DateFormat('yyyy/MM/dd - hh:mm a').format(convertToDateTime(donation.donationDate)),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 11,
                          ),
                        ),

                      ],
                    ),
                  ),
                  _buildStatusLabel(status),
                ],
              ),
              const SizedBox(height: 10),
              if (donation.itemImageUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    "https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=500",
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      donation.itemName ?? '',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(99, 60, 167, 1),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '${donation.itemCount} قطعة',
                    style: TextStyle(
                      color:Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'نوع التبرع: ${donation.category}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                ),
              ),
              if (donation.notes != null && donation.notes!.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  'ملاحظات: ${donation.notes!}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 8),
              _buildActionButtons(donation),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusLabel(DonationStatus status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: 14, color: status.color),
          const SizedBox(width: 4),
          Text(
            status.arabicName,
            style: TextStyle(
              color: status.color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(DonationModel donation) {
    return Row(
      children: [
        Expanded(
          child: TextButton.icon(
            icon: const Icon(Icons.edit, size: 16),
            label: const Text('تغيير الحالة', style: TextStyle(fontSize: 12)),
            style: TextButton.styleFrom(
              foregroundColor: const Color.fromRGBO(99, 60, 167, 1),
              backgroundColor: const Color.fromRGBO(99, 60, 167, 0.1),
              padding: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => _showStatusDialog(donation),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: TextButton.icon(
            icon: const Icon(Icons.info_outline, size: 16),
            label: const Text('التفاصيل', style: TextStyle(fontSize: 12)),
            style: TextButton.styleFrom(
              foregroundColor: Colors.grey[700],
              backgroundColor: Colors.grey[100],
              padding: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => _showDonationDetails(donation),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            'لا توجد تبرعات متاحة',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _showStatusDialog(DonationModel donation) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('تغيير حالة التبرع',
              style: TextStyle(color: Color.fromRGBO(99, 60, 167, 1))),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: DonationStatus.values.map((status) {
              return ListTile(
                leading: Icon(status.icon, color: status.color),
                title: Text(status.arabicName),
                trailing: donation.status == status.arabicName
                    ? Icon(Icons.check, color: status.color)
                    : null,
                onTap: () {
                  _updateDonationStatus(donation, status);
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
          ],
        );
      },
    );
  }

  void _updateDonationStatus(DonationModel donation, DonationStatus newStatus) {
    setState(() {
      donation.status = newStatus.arabicName;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم تغيير الحالة إلى ${newStatus.arabicName}'),
        backgroundColor: newStatus.color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _showDonationDetails(DonationModel donation) {
    final status = DonationStatus.values.firstWhere(
      (s) => s.arabicName == donation.status,
      orElse: () => DonationStatus.pending,
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Color.fromRGBO(230, 202, 179, 1),
                      backgroundImage: NetworkImage(
                        'https://randomuser.me/api/portraits/lego/5.jpg',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            donation.donorName ?? '',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color.fromRGBO(99, 60, 167, 1),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('yyyy/MM/dd - hh:mm a').format(convertToDateTime(donation.donationDate)),
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 11,
                            ),
                          ),

                        ],
                      ),
                    ),
                    _buildStatusLabel(status),
                  ],
                ),
                const SizedBox(height: 24),
                if (donation.itemImageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      "https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=500",
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 16),
                _buildDetailItem('نوع التبرع', donation.category ?? ''),
                _buildDetailItem('الكمية', '${donation.itemCount} قطعة'),
                if (donation.notes != null && donation.notes!.isNotEmpty)
                  _buildDetailItem('ملاحظات', donation.notes!),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromRGBO(99, 60, 167, 1),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => _showStatusDialog(donation),
                    child: const Text('تغيير حالة التبرع'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  DateTime convertToDateTime(dynamic date) {
  if (date is Timestamp) {
    return date.toDate();
  } else if (date is DateTime) {
    return date;
  } else {
    return DateTime.now();
  }
}


  Widget _buildDetailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16, top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(99, 60, 167, 1),
            ),
          ),
        ],
      ),
    );
  }
}
