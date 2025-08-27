import 'package:bookly_mvvm/Core/Widgets/my_custom_text_widget.dart';
import 'package:flutter/material.dart';

class MyCustomBookRating extends StatelessWidget {
  const MyCustomBookRating({
    super.key,
    this.mainAxisALignment,
    required this.bookAverageRating,
    required this.bookRatingsCount,
  });
  final MainAxisAlignment? mainAxisALignment;
  final num bookAverageRating;
  final int bookRatingsCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisALignment ?? MainAxisAlignment.start,
      children: [
        const Icon(Icons.star, color: Colors.yellow, size: 15),
        const SizedBox(width: 5),
        MyCustomTextWidget(
          text: "$bookAverageRating",
          textSize: 17,
          textFontWeight: FontWeight.bold,
        ),
        const SizedBox(width: 5),
        MyCustomTextWidget(
          text: "($bookRatingsCount)",
          textSize: 15,
          textCoLor: Colors.grey,
        ),
      ],
    );
  }
}
