import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_book_details_section.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/Widgets/my_similar_book_details_section.dart';
import 'package:flutter/material.dart';

class MyCustomBookDetaiLsViewBody extends StatelessWidget {
  const MyCustomBookDetaiLsViewBody({super.key, required this.myBookModeL});
  final BookModel myBookModeL;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: MyCustomBookDetaiLsSection(myBookModeL: myBookModeL),
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: MyCustomSimiLarBookDetaiLsSection(),
          ),
        ],
      ),
    );
  }
}
