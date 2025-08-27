import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';

class MyCustomBookDetaiLsViewTextTitLe extends StatelessWidget {
  const MyCustomBookDetaiLsViewTextTitLe({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 20, bottom: 10),
      child: MyCustomTextWidget(
        text: "You can aLso Like",
        textSize: 20,
        textFontWeight: FontWeight.bold,
      ),
    );
  }
}
