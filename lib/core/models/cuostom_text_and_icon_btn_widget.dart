import 'package:flutter/material.dart';
class CuostomTextAndIconBtnWidget extends StatelessWidget {
  final String? txt;
  final IconData? icon;
  final Color? color;
  final void Function()? onTap;
  final bool isShowIcon;

  const CuostomTextAndIconBtnWidget({
    super.key,
    this.txt,
    this.icon,
    this.color, 
    this.onTap,
    this.isShowIcon=true,
  });

  @override
  Widget build(BuildContext context) {
    Color colorType= color ?? const Color.fromARGB(176, 224, 224, 224);
    return InkWell(
      onTap:onTap ,
      child: Container(
        padding: const EdgeInsets.symmetric(
        horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
        color: const Color.fromARGB(255, 247, 246, 246),
        borderRadius: BorderRadius.circular(4),
        border: Border.all( color: colorType, width: 1.25),
        boxShadow: [ BoxShadow(color:const Color(0xFF9E9E9E).withOpacity(0.1),blurRadius: 4,spreadRadius: 1,),],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if(isShowIcon)
          Icon( icon ?? Icons.edit_calendar_outlined, size: 15,color:color),
          const SizedBox(width: 6),
          Text( txt ?? 'تعديل',style: TextStyle( fontSize: 14, color: color,)),
        ]),
      ),
    );                 
  }
}