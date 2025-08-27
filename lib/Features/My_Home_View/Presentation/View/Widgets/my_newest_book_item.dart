import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_book_image_widget.dart';
import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_rating.dart';
import 'package:flutter/material.dart';

class MyCustomNewestBookItem extends StatelessWidget {
  const MyCustomNewestBookItem({super.key, required this.myBookModeL});
  final BookModel myBookModeL;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: MyCustomBookImageWidget(
                imageUrL: myBookModeL.volumeInfo.imageLinks?.thumbnail ?? "",
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: MyCustomTextWidget(
                      text: myBookModeL.volumeInfo.title ?? "No TitLe Found.",
                      textSize: 17,
                      textFontWeight: FontWeight.bold,
                      textMaxLines: 2,
                      textOverfLow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: MyCustomTextWidget(
                      text:
                          myBookModeL.volumeInfo.authors?[0] ??
                          "No Author Found.",
                      textSize: 15,
                      textCoLor: Colors.grey,
                      textMaxLines: 1,
                      textOverfLow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const MyCustomTextWidget(
                        text: "Free",
                        textSize: 17,
                        textFontWeight: FontWeight.bold,
                      ),
                      const Spacer(),
                      MyCustomBookRating(
                        bookAverageRating:
                            myBookModeL.volumeInfo.averageRating ?? 0,
                        bookRatingsCount:
                            myBookModeL.volumeInfo.ratingsCount ?? 0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
