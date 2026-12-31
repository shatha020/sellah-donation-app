import 'package:donate_app/routes.dart';
import 'package:donate_app/features/settings/screen/profile_screen.dart';
import 'package:donate_app/features/settings/widgets/setting_card_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/storage/app_storage.dart';
import '../../../core/widgets/language_selector_widget.dart';
import '../../charity/screen/add_request_donation_screen.dart';
import '../../charity/screen/lncoming_donations_screen.dart';
import '../../charity/screen/request_donation_screen.dart';
import '../../donation/screen/donation_history_screen.dart';
import '../widgets/profile_header_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            flexibleSpace: const FlexibleSpaceBar(
              background: ProfileHeaderWidget(),
            ),
            pinned: true,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.help_outline, color: Colors.white),
             onPressed: () {},
              ),
            ],
          ),

          // New Settings Content
          SliverList(
            delegate: SliverChildListDelegate([
              // Account Section
              _buildModernSection(
                title: 'account'.tr,
                items: [
                  SettingCardWidgets(
                    icon: Icons.person_outline,
                    title: 'profile'.tr,
                    subtitle: 'edit_profile_info'.tr,
                    color: Colors.blue[400],
                    onTap: () => Get.to(()=>const ProfileScreen()),
                  ),
                  SettingCardWidgets(
                    icon: Icons.favorite_outline,
                    title: 'my_donations'.tr,
                    subtitle: 'view_donation_history'.tr,
                    color: Colors.pink[300],
                    onTap: () => Get.to(()=> const DonationRecordsScreen()),
                  ),
                  SettingCardWidgets(
                    icon: Icons.history,
                    title: 'donation_history'.tr,
                    subtitle: 'view_all_previous_donations'.tr,
                    color: Colors.purple[300],
                    onTap: () => Get.to(()=>  const DonationRecordsScreen()),
                  ),
                ],
              ),

              // Preferences Section
              _buildModernSection(
                title: 'preferences'.tr,
                items: [
                  SettingCardWidgets(
                    onTap: () {
                      Get.to(()=>const RequestDonationScreenj());
                    },
                    icon: Icons.notifications_outlined,
                    title: 'notifications'.tr,
                    subtitle: 'manage_notifications'.tr,
                    color: Colors.orange[300],
                    trailing: Switch(
                      value: true,
                      onChanged: (v) {},
                      activeColor: Theme.of(context).primaryColor,
                    ),
                  ),
                  SettingCardWidgets(
                    icon: Icons.language,
                    title: 'app_language'.tr,
                    subtitle: Get.locale?.languageCode == 'ar' ? 'العربية' : 'English',
                    color: Colors.teal[300]!,
                    onTap: () => _showLanguageDialog(context),
                  ),
                ],
              ),

              // App Section
              _buildModernSection(
                title: 'about_app'.tr,
                items: [
                  SettingCardWidgets(
                    icon: Icons.privacy_tip_outlined,
                    title: 'privacy_security'.tr,
                    subtitle: 'privacy_terms'.tr,
                    color: Colors.green[400],
                    onTap: () {},
                  ),
                  SettingCardWidgets(
                    icon: Icons.star_outline,
                    title: 'rate_app'.tr,
                    subtitle: 'share_feedback'.tr,
                    color: Colors.amber[600],
                  ),
                  SettingCardWidgets(
                    onTap: () async{
                          final FirebaseAuth auth = FirebaseAuth.instance;
                      await auth.signOut();
                      await AppStorage.clearUser();

                      Get.offAllNamed(Routes.loginScreen); 
                    }
                    ,
                    icon: Icons.logout,
                    title: 'تسجيل الخروج'.tr,
                    subtitle: 'مغادرة التطبيق'.tr,
                    color: Colors.blueGrey[400],
                  ),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildModernSection({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const LanguageSelectorWidget(),
    );
  }
}