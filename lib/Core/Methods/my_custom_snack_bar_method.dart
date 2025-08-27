import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';

void myCustomSnackBarMethod(context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: MyCustomTextWidget(
        text: text,
        textSize: 15,
        textCoLor: Colors.white,
        textFontWeight: FontWeight.bold,
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.black,
    ),
  );
}
