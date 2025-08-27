import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_home_view_app_bar.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_home_view_body.dart';
import 'package:flutter/material.dart';

class MyHomeView extends StatelessWidget {
  const MyHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const MyCustomHomeViewAPPBar(),
      ),
      body: const MyCustomHomeViewBody(),
    );
  }
}
