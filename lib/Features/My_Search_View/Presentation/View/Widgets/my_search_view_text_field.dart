import 'package:bookly_mvvm/Features/My_Search_View/Presentation/Manager/My_Custom_Fetch_Search_Books_Cubit/my_custom_fetch_search_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class MyCustomSearchViewTextFieLd extends StatelessWidget {
  const MyCustomSearchViewTextFieLd({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Colors.white,
      style: GoogleFonts.lumanosimo(color: Colors.white, fontSize: 15),
      onSubmitted: (bookName) {
        BlocProvider.of<MyCustomFetchSearchBooksCubit>(
          context,
        ).myCustomFetchSearchBooksMethod(bookName: bookName, pageNumber: 0);
      },
      decoration: InputDecoration(
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
        hintText: "Search",
        hintStyle: GoogleFonts.lumanosimo(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
        suffixIcon: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search, size: 25, color: Colors.white),
        ),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white),
      borderRadius: BorderRadius.circular(12),
    );
  }
}
