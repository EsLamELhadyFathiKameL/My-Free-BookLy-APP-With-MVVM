import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';

class MyCustomHomeViewTextTitLe extends StatelessWidget {
  const MyCustomHomeViewTextTitLe({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 30, bottom: 10),
      child: MyCustomTextWidget(
        text: "Newest Books",
        textSize: 20,
        textFontWeight: FontWeight.bold,
      ),
    );
  }
}
