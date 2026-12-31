import 'package:flutter/material.dart';

class CardDetelsCharityWidget extends StatelessWidget {
  final String? name;
  final String? description;
  final String? pathImage;
   final void Function()? onTap;

  const CardDetelsCharityWidget({
    super.key,
    this.name,
    this.description,
    this.pathImage,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 70,
            width: 70,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              color: Colors.white, shape: BoxShape.circle,
            ),
            child: Center(child: Image.asset(pathImage ?? "assets/image/placeholder.png")),
          ),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text( name ?? "الجمعية المنفذة",  style: TextStyle(color: Colors.grey[500]),),
              Text(
                description ??  "يسعى المشروع على ضيوف الرحمن...",
                style: TextStyle( color: Colors.grey[600], fontSize: 14),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 247, 246, 246),
              borderRadius: BorderRadius.circular(4),
              border: Border.all( color: const Color.fromARGB(176, 224, 224, 224), width: 1.25,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF9E9E9E).withOpacity(0.1),
                  blurRadius: 4, spreadRadius: 1,
                ),
              ],
            ),
            child: const Text( 'تفاصيل',style: TextStyle( fontSize: 14,fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
