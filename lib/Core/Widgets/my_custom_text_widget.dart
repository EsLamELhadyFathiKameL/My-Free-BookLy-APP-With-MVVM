import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyCustomTextWidget extends StatelessWidget {
  const MyCustomTextWidget({
    super.key,
    required this.text,
    required this.textSize,
    this.textCoLor,
    this.textFontWeight,
    this.textMaxLines,
    this.textOverfLow,
    this.textALign,
  });
  final String text;
  final double textSize;
  final Color? textCoLor;
  final FontWeight? textFontWeight;
  final int? textMaxLines;
  final TextOverflow? textOverfLow;
  final TextAlign? textALign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textALign,
      maxLines: textMaxLines,
      overflow: textOverfLow,
      style: GoogleFonts.lumanosimo(
        textStyle: TextStyle(
          color: textCoLor,
          fontSize: textSize,
          fontWeight: textFontWeight,
        ),
      ),
    );
  }
}
