import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomWidgetText extends StatelessWidget {
  final String? text;
  final double? size;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final TextStyle? style;
  const CustomWidgetText({
    super.key,
    this.text,
    this.size,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      textAlign: textAlign,

      style:
          style ??
          TextStyle(
            fontSize: size ?? 12.sp,
            fontWeight: fontWeight ?? FontWeight.w300,
            color: color ?? Color(0xFF334A78),
          ),
    );
  }
}
