import 'package:flutter/material.dart';

class CustomCategoryCardWidget extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback? onTap;
  final bool isFeatured;

  const CustomCategoryCardWidget({
    super.key,
    required this.title,
    required this.imagePath,
    this.onTap,
    this.isFeatured = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: isFeatured 
            ? const Color(0xFFF5E9E0).withOpacity(0.8) 
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashColor: Colors.orange.withOpacity(0.9),
          highlightColor: Colors.orange.withOpacity(0.05),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Image
                Hero(
                  tag: 'category_$title',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      imagePath,
                      height: 60,
                      width: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Title
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isFeatured 
                          ? const Color(0xFF6D4C41) 
                          : const Color(0xFF424242),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                
                // Arrow Icon
                Icon(
                  isFeatured 
                      ? Icons.arrow_forward 
                      : Icons.arrow_forward_ios,
                  color: isFeatured 
                      ? const Color(0xFF6D4C41) 
                      : Colors.grey[600],
                  size: isFeatured ? 20 : 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}