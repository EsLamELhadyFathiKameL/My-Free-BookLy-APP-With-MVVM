import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';

class MyCustomSearchViewTextTitLe extends StatelessWidget {
  const MyCustomSearchViewTextTitLe({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 30, bottom: 10),
      child: MyCustomTextWidget(
        text: "Search ResuLts",
        textSize: 20,
        textFontWeight: FontWeight.bold,
      ),
    );
  }
}
