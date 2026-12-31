import 'package:flutter/material.dart';

class DonationFeatureCardWidget extends StatelessWidget {
  final double width;
  final double height;
  final IconData icon;
  final String title;
  final String? titleUp;
  final void Function()? onTap;
  final bool isShow;
  const DonationFeatureCardWidget({
    super.key,
    required this.width,
    required this.height,
    required this.icon,
    required this.title,
    this.onTap,
    this.isShow=false,
    this.titleUp,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12),
          boxShadow: [ BoxShadow(color: Colors.black.withOpacity(0.05),blurRadius: 8,offset: const Offset(0, 2),)],
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if(isShow)
                  Text(titleUp?? '',
                      style: TextStyle(  fontSize: width * 0.08, fontWeight: FontWeight.w600,color: Colors.grey[500]),
                      overflow: TextOverflow.ellipsis,
                    ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(8), ),
                    child:Icon(icon, color: Theme.of(context).primaryColor, size: 24),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(title,
                      style: TextStyle(  fontSize: width * 0.1, fontWeight: FontWeight.w600,),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if(!isShow)
                  Icon(Icons.arrow_forward, size: 18, color: Colors.grey[600]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
