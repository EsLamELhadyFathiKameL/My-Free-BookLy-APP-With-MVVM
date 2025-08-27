import 'package:flutter/material.dart';

class MyCustomBookDetaiLsViewAPPBar extends StatelessWidget {
  const MyCustomBookDetaiLsViewAPPBar({super.key});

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
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shopping_cart, size: 25, color: Colors.white),
        ),
      ],
    );
  }
}
