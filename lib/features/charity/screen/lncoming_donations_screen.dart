import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:donate_app/core/widgets/custom_loadinglndicator_widget.dart';
import 'package:donate_app/features/charity/screen/add_request_donation_screen.dart';
import 'package:donate_app/utill/color_resources.dart';
import '../controller/request_donation_controller.dart';
import '../widgets/donation_card_widget.dart';

class RequestDonationScreenj extends StatelessWidget {
  const RequestDonationScreenj({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: GetBuilder<RequestDonationController>(
        init: RequestDonationController(),
        builder: (controller) {
          return RefreshIndicator(
            onRefresh: controller.fetchDonations,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  automaticallyImplyLeading: false,
                  pinned: true,
                  collapsedHeight: 180,
                  flexibleSpace: _buildHeaderSection(controller),
                ),
                _buildDonationListSection(controller),
              ],
            ),
          );
        },
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('إدارة التبرعات', 
        style: TextStyle(fontWeight: FontWeight.bold)),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.add, size: 28),
          onPressed: () => Get.to(() => const AddDonationRequestScreen()),
        ),
      ],
      elevation: 0,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ColorResources.primaryColor,
              ColorResources.primaryColor.withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(RequestDonationController controller) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ColorResources.primaryColor,
            ColorResources.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSearchBar(controller),
          const SizedBox(height: 16),
          _buildStatsOverview(controller),
          const SizedBox(height: 16),
          _buildStatusFilter(controller),
        ],
      ),
    );
  }

  Widget _buildSearchBar(RequestDonationController controller) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(12),
      shadowColor: Colors.black.withOpacity(0.1),
      child: TextField(
        controller: controller.searchController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          prefixIcon: const Icon(Icons.search, color: ColorResources.primaryColor),
          suffixIcon: IconButton(
            icon: const Icon(Icons.filter_list, color: ColorResources.primaryColor),
            onPressed: _showAdvancedFilter,
          ),
          hintText: 'ابحث عن تبرع...',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
        onChanged: controller.onChange,
      ),
    );
  }

  Widget _buildStatusFilter(RequestDonationController controller) {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _buildStatusChip('الكل', 'all', controller, null),
          const SizedBox(width: 8),
          _buildStatusChip('مفتوحة', 'open', controller, Colors.green),
          const SizedBox(width: 8),
          _buildStatusChip('مغلقة', 'closed', controller, Colors.blue),
          const SizedBox(width: 8),
          _buildStatusChip('معلقة', 'pending', controller, Colors.orange),
          const SizedBox(width: 8),
          _buildStatusChip('ملغاة', 'canceled', controller, Colors.red),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String label, String value, 
      RequestDonationController controller, Color? color) {
    final isSelected = controller.statusDonations == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,

      labelStyle: const TextStyle(
    
        fontWeight: FontWeight.w500,
      ),
      backgroundColor: Colors.white,
      selectedColor: color ?? ColorResources.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected 
              ? Colors.transparent 
              : Colors.grey.withOpacity(0.3),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: isSelected ? 2 : 0,
    );
  }

  Widget _buildStatsOverview(RequestDonationController controller) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(Icons.list_alt, '24', 'إجمالي', 
              ColorResources.primaryColor),
          _buildStatItem(Icons.check_circle, '18', 'مكتملة', Colors.green),
          _buildStatItem(Icons.access_time, '6', 'قيد الانتظار', Colors.orange),
          _buildStatItem(Icons.cancel, '0', 'ملغاة', Colors.red),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String title, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: color),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
          
          ),
        ),
      ],
    );
  }

  Widget _buildDonationListSection(RequestDonationController controller) {
    if (controller.isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CustomLoadingIndicator()),
      );
    }

    if (controller.filteredDonations.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.inbox_outlined, 
                  size: 64, 
          
                  ),
              const SizedBox(height: 16),
              const Text(
                'لا توجد تبرعات متاحة',
                style: TextStyle(
         
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: controller.fetchDonations,
                child: const Text(
                  'إعادة تحميل',
                  style: TextStyle(color: ColorResources.primaryColor),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final donation = controller.filteredDonations[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DonationCardWidget(
                requestDonation: donation,
    
              ),
            );
          },
          childCount: controller.filteredDonations.length,
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () => Get.to(() => const AddDonationRequestScreen()),
      backgroundColor: ColorResources.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }

  void _showAdvancedFilter() {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Wrap(
          children: [
            Center(
              child: Container(
                width: 60,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const Text(
              'تصفية متقدمة',
              
            ),
            const SizedBox(height: 24),
            
            // فلترة حسب النوع
            const Text('نوع التبرع'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildFilterChip('مالي', Icons.attach_money),
                _buildFilterChip('ملابس', Icons.checkroom),
                _buildFilterChip('طعام', Icons.fastfood),
                _buildFilterChip('أدوات', Icons.home),
                _buildFilterChip('أخرى', Icons.category),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // فلترة حسب التاريخ
            const Text('الفترة الزمنية', ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today, size: 16),
                    label: const Text('من تاريخ'),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today, size: 16),
                    label: const Text('إلى تاريخ'),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // أزرار التطبيق والإلغاء
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: ColorResources.primaryColor),
                    ),
                    onPressed: () => Get.back(),
                    child: const Text(
                      'إلغاء',
                      style: TextStyle(color: ColorResources.primaryColor),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: ColorResources.primaryColor,
                    ),
                    onPressed: () {
                      // تطبيق الفلتر هنا
                      Get.back();
                    },
                    child: const Text('تطبيق الفلتر'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData icon) {
    return FilterChip(
      label: Text(label),
      avatar: Icon(icon, size: 16),
      selected: false,
      onSelected: (bool value) {},
      selectedColor: ColorResources.primaryColor.withOpacity(0.2),
      checkmarkColor: ColorResources.primaryColor,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)),
      showCheckmark: false,
    );
  }




}