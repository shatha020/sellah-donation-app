import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget{
  final String? title;
  final bool isHome;
  final bool isShowAction;
  final bool? isCenterTitle;
  final void Function()? onPressedIconAdd;
  final IconData? icon;
  final bool isShowBorder;
  const CustomAppBarWidget({
    super.key, 
    this.title, 
    this.isHome=false,
    this.isShowAction=false,
    this.isCenterTitle=false,
    this.onPressedIconAdd,
    this.icon,
    this.isShowBorder=false,
  });


  @override
  Widget build(BuildContext context) {
    return AppBar(
      shape: isShowBorder? const Border( bottom: BorderSide.none, ):null,
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: isCenterTitle ?? false,
      title: isHome ? Row(
        children: [

          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey, width: 1),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text( 'welcome'.tr, style: const TextStyle(fontSize: 14)),
              Row(
                children: [
                  Text( title ??  'login'.tr, style: TextStyle(fontSize: 16, color: Colors.grey[500])),
                  if(title==null)
                  Icon( Get.locale?.languageCode=="ar"? Icons.keyboard_arrow_left_outlined:Icons.keyboard_arrow_right_outlined,size: 16, color: Colors.grey[500],),
                ],
              ),
            ],
          ),
       
        ],
      ):  Text( title ?? 'welcome'.tr, style: const TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
        actions:  [
          if(isShowAction)...[
            IconButton(
              icon:  Icon(icon?? Icons.add),
              onPressed: onPressedIconAdd,
            ),
          ],

        if(isHome) ...[
        IconButton(
          icon: const Icon(Icons.search_outlined),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          onPressed: () {},
        ),
        ]
      ],
    );
  }
  
  @override
  Size get preferredSize => const Size(double.maxFinite, 50);
}

