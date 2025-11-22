import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double? size;
  final FontWeight? weight;
  final Color? color;
  final TextAlign? align;
  final String? fontFamily;
  final int? maxLines;
  final TextOverflow? overflow;

  const CustomText(
    this.text, {
    super.key,
    this.size,
    this.weight,
    this.color,
    this.align,
    this.fontFamily,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontSize: size ?? 16,
        fontWeight: weight ?? FontWeight.w400,
        color: color ?? Colors.black,
        fontFamily: fontFamily ?? 'Inter', // default font
      ),
    );
  }
}
