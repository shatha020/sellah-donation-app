import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/title_widget.dart';

class AdditionalIdeasListWidget extends StatelessWidget {
  const AdditionalIdeasListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      'Campaigns',
      'Volunteering',
      'School',
      'Environment',
      'Others',
    ];

    List<IconData> icons = [
      Icons.campaign_outlined,
      Icons.volunteer_activism_outlined,
      Icons.school_outlined,
      Icons.eco_outlined,
      Icons.category_outlined,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
         Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: TitleWidget(
            title: "Campaign by Organizations".tr,
            onTap: () {
              // Get.to(()=> const DonationScreens()  );
            },
          ),
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: titles.length,
            itemBuilder: (context, index) {
              return _AnimatedIdeaCard(
                icon: icons[index],
                title: titles[index],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _AnimatedIdeaCard extends StatefulWidget {
  final IconData icon;
  final String title;

  const _AnimatedIdeaCard({required this.icon, required this.title});

  @override
  State<_AnimatedIdeaCard> createState() => _AnimatedIdeaCardState();
}

class _AnimatedIdeaCardState extends State<_AnimatedIdeaCard> with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  void _onTapDown(_) => setState(() => _scale = 0.95);
  void _onTapUp(_) => setState(() => _scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                Colors.white,
                Colors.grey.shade100,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child:   Icon(widget.icon, color: Theme.of(context).primaryColor, size: 30),        ),
      ),
    );
  }
}
