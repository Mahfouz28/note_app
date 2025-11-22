import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hint;
  final String? hintText;
  final String? fontFamily;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final int? maxLines;
  final int? minLines;
  final bool autofocus;
  final void Function(String)? onChanged;

  const CustomTextFormField({
    super.key,
    this.controller,
    this.hint,
    this.hintText,
    this.fontFamily,
    this.textStyle,
    this.hintStyle,
    this.maxLines,
    this.minLines,
    this.autofocus = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      maxLines: maxLines ?? (hint == 'Title' ? 2 : null), // Title: max 2 lines
      minLines: minLines,
      onChanged: onChanged,
      style:
          textStyle ??
          TextStyle(
            fontFamily: fontFamily ?? 'Nunito',
            fontSize: hint == 'Title' ? 48 : 23,
            fontWeight: hint == 'Title' ? FontWeight.w400 : FontWeight.normal,
            color: Colors.black87,
            height: hint == 'Title' ? 1.1 : 1.5,
          ),
      decoration: InputDecoration(
        hintText: hint ?? hintText,
        hintStyle:
            hintStyle ??
            TextStyle(
              fontFamily: fontFamily ?? (hint == 'Title' ? 'Otama' : 'Nunito'),
              fontSize: hint == 'Title' ? 48 : 23,
              fontWeight: FontWeight.w400,
              color: Colors.grey.shade400,
              height: hint == 'Title' ? 1.1 : 1.5,
            ),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        contentPadding: EdgeInsets.zero,
        isDense: true,
      ),
      cursorColor: Colors.teal.shade700,
      cursorWidth: 3,
      cursorRadius: const Radius.circular(2),
    );
  }
}
