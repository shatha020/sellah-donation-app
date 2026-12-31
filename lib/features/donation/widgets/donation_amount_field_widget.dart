import 'package:flutter/material.dart';

class CustomDonationAmountField extends StatelessWidget {
  final FocusNode focusNode;
  final TextEditingController? controller;
  final String hintText;

  const CustomDonationAmountField({
    super.key,
    required this.focusNode,
    this.controller,
    this.hintText = "مبلغ التبرع",
  });

  @override
  Widget build(BuildContext context) {
    return Container( height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: focusNode.hasFocus
              ? const Color.fromARGB(255, 137, 141, 147)
              : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: TextInputType.number,
              onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
              onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
              decoration: InputDecoration(
                fillColor: const Color.fromRGBO(243, 244, 246, 1),
                filled: !focusNode.hasFocus,
                hintText: hintText,
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).primaryColor,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(243, 244, 246, 1),
              border: focusNode.hasFocus
                  ? Border(
                      bottom: BorderSide(
                        color: Theme.of(context).primaryColor,
                        width: 2,
                      ),
                    )
                  : null,
            ),
            child: const Text("ريال"),
          ),
        ],
      ),
    );
  }
}
