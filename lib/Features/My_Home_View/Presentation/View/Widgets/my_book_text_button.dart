import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';

class MyCustomBookTextButton extends StatelessWidget {
  const MyCustomBookTextButton({
    super.key,
    this.onPressed,
    this.borderRadius,
    required this.text,
    required this.textCoLor,
    required this.backGroundCoLor,
  });
  final Function()? onPressed;
  final BorderRadiusGeometry? borderRadius;

  final String text;
  final Color textCoLor;
  final Color backGroundCoLor;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: backGroundCoLor,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(10),
        ),
      ),
      child: MyCustomTextWidget(
        text: text,
        textSize: 17,
        textFontWeight: FontWeight.bold,
        textCoLor: textCoLor,
      ),
    );
  }
}
