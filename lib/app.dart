import 'package:donate_app/features/home/screen/home_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'features/donor/screen/donation_donor_screen.dart';
import 'features/donation/screen/donations_screen.dart';
import 'features/services/screen/services_screen.dart';
import 'features/settings/screen/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const DonationScreens(
     
    ),
    const DonationDonorScreen(),
  
    const ServicesScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex], // لا يوجد تأثير انتقال
      bottomNavigationBar: _buildStaticBottomNavBar(),
      floatingActionButton: FloatingActionButton(


        onPressed: () {
          // إضافة أي إجراء عند الضغط على الزر العائم
          // Get.to(const TestUiDetels());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStaticBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 0.3)),
      ),
      
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        // selectedItemColor: const Color.fromRGBO(1, 121, 96, 1),
        // selectedLabelStyle: const TextStyle(color:Color.fromRGBO(1, 121, 96, 1) ),
        unselectedLabelStyle: const TextStyle(color: Colors.grey),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        elevation: 0,
        items: [
          _buildNavItem(Icons.home_outlined, Icons.home, 'home'.tr, 0),
          _buildNavItem(Icons.volunteer_activism_outlined,
              Icons.volunteer_activism, 'opportunities'.tr, 1),
          _buildNavItem(
              Icons.add_circle_outline, Icons.add_circle, 'donatee'.tr, 2),
          _buildNavItem(
              Icons.widgets_outlined, Icons.widgets, 'services'.tr, 3),
          _buildNavItem(
              Icons.more_horiz_outlined, Icons.more_horiz, 'more'.tr, 4),
            
              
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
      IconData outlineIcon, IconData filledIcon, String label, int index) {
    return BottomNavigationBarItem(
      icon: Column(
        children: [
          // الخط العلوي
          Container(
            height: 2,
            width: 30,
            color: _currentIndex == index ?Theme.of(context).primaryColor : Colors.transparent,
          ),
          const SizedBox(height: 4),
          // الأيقونة
          Icon(
            _currentIndex == index ? filledIcon : outlineIcon,
            size: 28,
          ),
        ],
      ),
      label: label,
    );
  }
}
      // bottomNavigationBar: Container(
      //   height: 60,
      //   decoration: BoxDecoration(
      //     border: Border(top: BorderSide(color: Colors.grey[300]!)),
      //   ),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       _buildNavItem(Icons.home, 'الرئيسية'),
      //       _buildNavItem(Icons.landscape, 'الوقف'),
      //       _buildNavItem(Icons.volunteer_activism, 'الفرص'),
      //       _buildNavItem(Icons.widgets, 'الخدمات', isActive: true),
      //       _buildNavItem(Icons.more_horiz, 'المزيد'),
      //     ],
      //   ),
      // ),