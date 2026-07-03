import 'package:flutter/material.dart';

import '../../core/color.dart';

Widget customTextFormField({
  required String hint,
  required IconData icon,
  required TextEditingController textController,
  required FormFieldValidator? validator,
  String tag = '',
  int maxLines = 1,
  double radius = 50,
  double prefIconPadding = 0,
  ValueChanged<String>? onChange,
  FocusNode? focusNode,
  TextInputType textInputType = TextInputType.text,
}) {
  return TextFormField(
    style: const TextStyle(
      color: AppColor.style1secondary2,
      fontWeight: FontWeight.bold,
    ),
    focusNode: focusNode,
    textAlign: TextAlign.start,
    maxLines: maxLines,
    minLines: 1,
    validator: validator,
    controller: textController,
    keyboardType: textInputType,
    onFieldSubmitted: onChange,
    // onChanged: onChange,
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Colors.grey,
        fontWeight: FontWeight.w700,
        fontSize: 18,
      ),
      prefixIcon: Padding(
        padding: EdgeInsets.only(bottom: prefIconPadding),
        child: Icon(
          icon,
          color: AppColor.style1secondary2,
        ),
      ),
      fillColor: AppColor.style1main2,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: const BorderSide(
          // color: Colors.grey,
          color: AppColor.style1main2,
          width: 2,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: const BorderSide(
          // color: Colors.grey,
          color: AppColor.style1main2,
          width: 2,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: const BorderSide(
          // color: Colors.grey,
          color: AppColor.style1secondary1,
          width: 2,
        ),
      ),
    ),
    cursorColor: AppColor.style1secondary1,
  );
}
