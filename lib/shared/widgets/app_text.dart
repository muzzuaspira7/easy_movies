import 'package:easy_movies/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constant/app_colors.dart';

class AppText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  final double? letterSpacing;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool isTitle;

  const AppText(
    this.text, {
    super.key,
    this.fontSize = 18,
    this.fontWeight = FontWeight.normal,
    this.color = AppColors.textPrimary,
    this.textAlign = TextAlign.start,
    this.letterSpacing,
    this.maxLines,
    this.overflow,
    this.isTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
      style: isTitle
          ? GoogleFonts.outfit(
              fontSize: fontSize.sp,
              fontWeight: fontWeight,
              color: color,
              letterSpacing: letterSpacing?.sp ?? 1.sp,
            )
          : GoogleFonts.outfit(
              fontSize: fontSize.sp,
              fontWeight: fontWeight,
              color: color,
              letterSpacing: letterSpacing?.sp,
            ),
    );
  }
}
