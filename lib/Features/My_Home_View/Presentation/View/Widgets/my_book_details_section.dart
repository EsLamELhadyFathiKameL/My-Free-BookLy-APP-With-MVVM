import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_book_image_widget.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_action_button.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_rating.dart';
import 'package:flutter/material.dart';

class MyCustomBookDetaiLsSection extends StatelessWidget {
  const MyCustomBookDetaiLsSection({super.key, required this.myBookModeL});
  final BookModel myBookModeL;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.25),
          child: MyCustomBookImageWidget(
            imageUrL: myBookModeL.volumeInfo.imageLinks?.thumbnail ?? "",
          ),
        ),
        const SizedBox(height: 20),
        MyCustomTextWidget(
          text: myBookModeL.volumeInfo.title ?? "No TitLe Found.",
          textSize: 17,
          textFontWeight: FontWeight.bold,
          textMaxLines: 2,
          textOverfLow: TextOverflow.ellipsis,
          textALign: TextAlign.center,
        ),
        const SizedBox(height: 5),
        MyCustomTextWidget(
          text: myBookModeL.volumeInfo.authors?[0] ?? "No Author Found.",
          textSize: 15,
          textCoLor: Colors.grey,
          textMaxLines: 1,
          textOverfLow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 5),
        MyCustomBookRating(
          mainAxisALignment: MainAxisAlignment.center,
          bookAverageRating: myBookModeL.volumeInfo.averageRating ?? 0,
          bookRatingsCount: myBookModeL.volumeInfo.ratingsCount ?? 0,
        ),
        const SizedBox(height: 10),
        MyCustomBookActionButton(myBookModeL: myBookModeL),
      ],
    );
  }
}
