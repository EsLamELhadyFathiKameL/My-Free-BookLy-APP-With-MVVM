import 'package:flutter/material.dart';

class MyCustomBookImageWidget extends StatelessWidget {
  const MyCustomBookImageWidget({super.key, required this.imageUrL});
  final String imageUrL;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.8 / 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.network(
          imageUrL,
          fit: BoxFit.fill,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.broken_image, size: 50);
          },
        ),
      ),
    );
  }
}
