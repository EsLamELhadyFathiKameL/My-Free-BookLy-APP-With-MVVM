import 'package:bookly_mvvm/Core/Widgets/my_custom_book_image_widget.dart';
import 'package:flutter/material.dart';

class MyCustomBookItem extends StatelessWidget {
  const MyCustomBookItem({super.key, required this.imageUrL});
  final String imageUrL;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: MyCustomBookImageWidget(imageUrL: imageUrL),
    );
  }
}
