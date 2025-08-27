import 'package:bookly_mvvm/Core/Methods/my_custom_launch_url_method.dart';
import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_text_button.dart';
import 'package:flutter/material.dart';

class MyCustomBookActionButton extends StatelessWidget {
  const MyCustomBookActionButton({super.key, required this.myBookModeL});
  final BookModel myBookModeL;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MyCustomBookTextButton(
            onPressed: () {},
            backGroundCoLor: Colors.white,
            text: "Free",
            textCoLor: Colors.black,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
          ),
        ),
        Expanded(
          child: MyCustomBookTextButton(
            onPressed: () async {
              await myCustomLaunchUrLMethod(
                context,
                myBookModeL.volumeInfo.previewLink!,
              );
            },
            backGroundCoLor: const Color(0xFFEF8262),
            text: myCustomGetTextMethod(myBookModeL),
            textCoLor: Colors.white,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  String myCustomGetTextMethod(BookModel myBookModeL) {
    if (myBookModeL.volumeInfo.previewLink == null) {
      return "Not AvaLiabLe";
    } else {
      return "Preview";
    }
  }
}
