import 'package:bookly_mvvm/Core/UtiLs/my_custom_assets_data.dart';
import 'package:flutter/material.dart';

class MyCustomSearchViewAPPBar extends StatelessWidget {
  const MyCustomSearchViewAPPBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.close, size: 25, color: Colors.white),
        ),
        const Spacer(),
        Image.asset(MyCustomAssetsData.kLogoImage, height: 100, width: 100),
      ],
    );
  }
}
