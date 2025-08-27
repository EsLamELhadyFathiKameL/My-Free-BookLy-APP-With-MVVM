import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_assets_data.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyCustomHomeViewAPPBar extends StatelessWidget {
  const MyCustomHomeViewAPPBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(MyCustomAssetsData.kLogoImage, height: 100, width: 100),
        const Spacer(),
        IconButton(
          onPressed: () {
            GoRouter.of(context).push(MyCustomAPPRouter.kSearchView);
          },
          icon: const Icon(Icons.search, size: 30, color: Colors.white),
        ),
      ],
    );
  }
}
