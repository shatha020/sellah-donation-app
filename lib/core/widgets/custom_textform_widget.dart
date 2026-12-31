import 'package:flutter/material.dart';

class CustomTextformWidget extends StatelessWidget {
  final double? height;
  final String? hintText;
  final bool? isFilled;
  final FocusNode? focusNode;
  final Widget? prefixIcon;
  final Color? fillColor;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isMagin;
  final int? maxLines;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final bool isInputBorder;

  const CustomTextformWidget({
    super.key,
    this.height,
    this.hintText,
    this.isFilled = true,
    this.focusNode,
    this.prefixIcon,
    this.fillColor,
    this.suffixIcon,
    this.controller,
    this.validator,
    this.isMagin = true,
    this.maxLines = 1,
    this.keyboardType,
    this.onChanged,
    this.isInputBorder=true,
  });

  @override
  Widget build(BuildContext context) {
    final isMultiLine = (maxLines ?? 1) > 1;

    return Container(
      margin: isMagin ? const EdgeInsets.only(bottom: 10) : null,
      height: !isMultiLine ? (height ?? 45) : null, // لا نحدد ارتفاع إذا متعدد الأسطر
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey.shade300, width: 1),
      ),
      child: TextFormField(
        
        maxLines: maxLines,
        controller: controller,
        onFieldSubmitted: (value) => FocusScope.of(context).unfocus(),
        onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
        focusNode: focusNode,
        keyboardType: keyboardType ??  TextInputType.text,
        textAlignVertical: isMultiLine ? null : TextAlignVertical.center, // فقط في حالة سطر واحد
        decoration: InputDecoration(
          fillColor: fillColor ?? const Color.fromRGBO(243, 244, 246, 1),
          filled: isFilled,
          hintText: !isMultiLine ? hintText ?? "مبلغ التبرع" : null,
          labelText:isMultiLine? hintText : null,
          labelStyle: TextStyle( fontSize: 14, color: Colors.grey[600],),
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          hintStyle: TextStyle( fontSize: 14,color: Colors.grey[600],
          ),
          border: InputBorder.none,
          contentPadding:  const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          focusedBorder: isInputBorder? UnderlineInputBorder( borderSide: BorderSide(  color: Theme.of(context).primaryColor, width: 2),):
          null,
        ),
        validator: validator,
        onChanged:onChanged,
        
      ),
    );
  }
}
