import 'package:bookly_mvvm/Features/My_Search_View/Presentation/View/Widgets/my_search_view_body.dart';
import 'package:flutter/material.dart';

import 'Widgets/my_search_view_app_bar.dart';

class MySearchView extends StatelessWidget {
  const MySearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const MyCustomSearchViewAPPBar(),
      ),
      body: const MyCustomSearchViewBody(),
    );
  }
}
