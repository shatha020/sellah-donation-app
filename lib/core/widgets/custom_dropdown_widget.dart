import 'package:flutter/material.dart';

class CustomDropdownWidget extends StatelessWidget {
  final String? value;
  final List<String>? items;
  final String? label;
  final IconData? icon;
  final ValueChanged<String?>? onChanged;

  const CustomDropdownWidget({
    super.key, this.value,
    this.items, 
    this.label,
    this.icon,
    this.onChanged
    });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        floatingLabelStyle: TextStyle( color: Colors.grey[600]),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300), ),
        prefixIcon: Icon(icon, color: Colors.grey, size: 20),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        filled: true,
        fillColor: Colors.white,
      ),
      items: items?.map((String value) {
        return DropdownMenuItem<String>(  value: value, child: Text(value, style: const TextStyle(fontSize: 14)) ); }).toList(),
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14, color: Colors.black),
      icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
      borderRadius: BorderRadius.circular(8),
    );
  }
}
